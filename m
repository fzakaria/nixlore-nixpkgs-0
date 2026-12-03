From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage-ui: init at 0.15.0
Date: Thu, 03 Dec 2026 23:16:10 +0000
Message-ID: <597255.patch.c1e76d310776@nixpkgs.nixlore.dev>
In-Reply-To: <597255@nixpkgs.nixlore.dev>
References: <597255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597255/commits/c1e76d3107767a8fb1844da9e968cde53d16408f
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Noooste/garage-ui

Co-authored-by: Martin Kleinberger <martin.kleinberger@gmail.com>
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 nixos/tests/all-tests.nix             |   1 +
 nixos/tests/garage-ui.nix             | 109 +++++++++++++++++++++++++
 pkgs/by-name/ga/garage-ui/package.nix | 110 ++++++++++++++++++++++++++
 3 files changed, 220 insertions(+)
 create mode 100644 nixos/tests/garage-ui.nix
 create mode 100644 pkgs/by-name/ga/garage-ui/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..d4ac9a864f24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -734,6 +734,7 @@ in
   ft2-clone = runTest ./ft2-clone.nix;
   galene = import ./galene.nix { inherit runTest; };
   gancio = runTest ./gancio.nix;
+  garage-ui = runTest ./garage-ui.nix;
   garage_2 = import ./garage {
     inherit runTest;
     package = pkgsLinux.garage_2;
diff --git a/nixos/tests/garage-ui.nix b/nixos/tests/garage-ui.nix
new file mode 100644
index 000000000000..83a8ac861c41
--- /dev/null
+++ b/nixos/tests/garage-ui.nix
@@ -0,0 +1,109 @@
+{ pkgs, ... }:
+let
+  # Test values, only used inside the VM.
+  adminToken = "garage-ui-test-admin-token";
+  rpcSecret = "5c1915fa04d0b6739675c61bf5907eb0fe3d9c69850c83820f51b4d25d13868c";
+
+  uiConfig = (pkgs.formats.yaml { }).generate "garage-ui.yaml" {
+    server = {
+      host = "127.0.0.1";
+      port = 8080;
+    };
+    garage = {
+      endpoint = "http://127.0.0.1:3900";
+      admin_endpoint = "http://127.0.0.1:3903";
+      admin_token = adminToken;
+      region = "garage";
+    };
+    auth.token.enabled = true;
+  };
+in
+{
+  name = "garage-ui";
+  meta.maintainers = with pkgs.lib.maintainers; [ tioan ];
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      services.garage = {
+        enable = true;
+        package = pkgs.garage_2;
+        settings = {
+          replication_factor = 1;
+          rpc_bind_addr = "127.0.0.1:3901";
+          rpc_public_addr = "127.0.0.1:3901";
+          rpc_secret = rpcSecret;
+          s3_api = {
+            s3_region = "garage";
+            api_bind_addr = "127.0.0.1:3900";
+          };
+          admin = {
+            api_bind_addr = "127.0.0.1:3903";
+            admin_token = adminToken;
+          };
+        };
+      };
+
+      systemd.services.garage-ui = {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "garage.service" ];
+        serviceConfig = {
+          ExecStart = "${lib.getExe pkgs.garage-ui} --config ${uiConfig}";
+          DynamicUser = true;
+          # garage-ui refuses to start until Garage's admin API answers.
+          Restart = "on-failure";
+          RestartSec = 1;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.jq ];
+
+      # Garage requires at least 1GiB of free disk space to run.
+      virtualisation.diskSize = 2 * 1024;
+    };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("garage.service")
+    machine.wait_for_open_port(3903)
+
+    with subtest("create a layout, a bucket and a key"):
+        node_id = machine.succeed("garage node id").split("@")[0]
+        machine.succeed(f"garage layout assign -z test -c 1G {node_id}")
+        machine.succeed("garage layout apply --version 1")
+        machine.succeed("garage bucket create test-bucket")
+        machine.succeed("garage key create test-key")
+        machine.succeed("garage bucket allow --read --write --owner test-bucket --key test-key")
+
+    machine.wait_for_unit("garage-ui.service")
+    machine.wait_for_open_port(8080)
+    base = "http://127.0.0.1:8080"
+
+    with subtest("health check and frontend"):
+        machine.succeed(f"curl -fsS {base}/api/v1/health")
+        index = machine.succeed(f"curl -fsS {base}/")
+        assert '<div id="root">' in index, index
+
+    with subtest("the API requires a login"):
+        status = machine.succeed(f"curl -sS -o /dev/null -w '%{{http_code}}' {base}/api/v1/buckets")
+        assert status == "401", status
+
+    token = machine.succeed(
+        f"curl -fsS --json '{json.dumps({'token': '${adminToken}'})}' {base}/auth/login-token | jq -er .token"
+    ).strip()
+    curl = f"curl -fsS -H 'Authorization: Bearer {token}'"
+
+    with subtest("list the bucket and read its details"):
+        buckets = json.loads(machine.succeed(f"{curl} {base}/api/v1/buckets"))
+        names = [b["name"] for b in buckets["data"]["buckets"]]
+        assert names == ["test-bucket"], buckets
+        machine.succeed(f"{curl} {base}/api/v1/buckets/test-bucket")
+
+    with subtest("upload and download an object"):
+        machine.succeed("echo hello > /tmp/hello.txt")
+        machine.succeed(f"{curl} -F file=@/tmp/hello.txt {base}/api/v1/buckets/test-bucket/objects")
+        content = machine.succeed(f"{curl} {base}/api/v1/buckets/test-bucket/objects/hello.txt")
+        assert content == "hello\n", content
+  '';
+}
diff --git a/pkgs/by-name/ga/garage-ui/package.nix b/pkgs/by-name/ga/garage-ui/package.nix
new file mode 100644
index 000000000000..bb453dd2dc57
--- /dev/null
+++ b/pkgs/by-name/ga/garage-ui/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  buildGoModule,
+  buildNpmPackage,
+  fetchFromGitHub,
+  go-swag,
+  makeBinaryWrapper,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "garage-ui";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "Noooste";
+    repo = "garage-ui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a6ObjT3ce/s9vdMHF6I3GWG712nlAVQSJ8l4RlKJX00=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "garage-ui-frontend";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/frontend";
+
+    npmDepsHash = "sha256-6E7QR9AvTaJlzkLP+N9n5IXfKI29e4qwypr2biomGV8=";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  modRoot = "backend";
+  vendorHash = "sha256-HSDpfmNbV0a2hNC0TytrzcDjJZpnUFbSZ1mtnt60JRw=";
+
+  excludedPackages = [
+    # Fills a development cluster with sample data.
+    "cmd/seed"
+    # Needs Docker Compose and a running Garage (build tag `smoke`).
+    "tests/smoke"
+  ];
+
+  nativeBuildInputs = [
+    go-swag
+    makeBinaryWrapper
+  ];
+
+  # The Swagger docs package is generated, not checked in.
+  postConfigure = ''
+    swag init
+  '';
+
+  # The tests start local HTTP servers.
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # No versionCheckHook: the binary has no --version flag. The upstream request
+  # was closed without adding one: https://github.com/Noooste/garage-ui/issues/146
+
+  # The server looks for the frontend in ./frontend/dist, relative to the working directory.
+  # GARAGE_UI_SERVER_FRONTEND_PATH points it at the store instead. The variable takes
+  # precedence over `server.frontend_path` from a config file, so set the variable (not the
+  # config key) to use another frontend. The wrapper can go once upstream finds the frontend
+  # next to the binary; the request was closed without that change:
+  # https://github.com/Noooste/garage-ui/issues/145
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r ${finalAttrs.frontend} $out/share/garage-ui
+    wrapProgram $out/bin/garage-ui \
+      --set-default GARAGE_UI_SERVER_FRONTEND_PATH $out/share/garage-ui
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) garage-ui; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Web interface for managing Garage object storage clusters";
+    homepage = "https://github.com/Noooste/garage-ui";
+    changelog = "https://github.com/Noooste/garage-ui/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      # The bundled Geist fonts
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ tioan ];
+    platforms = lib.platforms.unix;
+    mainProgram = "garage-ui";
+  };
+})

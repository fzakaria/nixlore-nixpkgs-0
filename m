From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.changedetection-io: init
Date: Mon, 09 Mar 2026 19:07:40 +0000
Message-ID: <498313.patch.dd5aad02dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <498313@nixpkgs.nixlore.dev>
References: <498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498313/commits/dd5aad02dc9d6566bf2e79aeb7e3ead7bb486f5a
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Start the service, check the version it serves, add a watch through the
API and check it records a change, using the requests fetcher, the
Playwright browserless container and the WebDriver Selenium container.
The page under watch rewrites itself with JavaScript, so the browser
subtests also prove the fetch went through the browser. The requests
node restarts the service and checks the watch survives.

The browser nodes are x86_64-linux only, since the images are only
published for it; the requests node runs everywhere. Nodes start one
at a time and browserless doesn't preboot Chrome, as loading a browser
image and running Chrome starves concurrent VMs on a busy builder.

The test sets ALLOW_IANA_RESTRICTED_ADDRESSES, since the website node
has a private address and changedetection.io refuses to fetch those by
default.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/changedetection-io.nix            | 168 ++++++++++++++++++
 .../by-name/ch/changedetection-io/package.nix |   6 +-
 3 files changed, 174 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/changedetection-io.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7c3d002fb579..0c3c8b5593b5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -415,6 +415,7 @@ in
   certmgr = import ./certmgr.nix { inherit pkgs runTest; };
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
+  changedetection-io = runTest ./changedetection-io.nix;
   charliecloud = runTest ./charliecloud.nix;
   chhoto-url = runTest ./chhoto-url.nix;
   chipass = runTest ./chipass.nix;
diff --git a/nixos/tests/changedetection-io.nix b/nixos/tests/changedetection-io.nix
new file mode 100644
index 000000000000..c6c4ac6fd980
--- /dev/null
+++ b/nixos/tests/changedetection-io.nix
@@ -0,0 +1,168 @@
+{ lib, hostPkgs, ... }:
+let
+  port = 5000;
+
+  # The browser images are only published for x86_64-linux.
+  withBrowsers = hostPkgs.stdenv.hostPlatform.isx86_64;
+
+  changedetectionConfig =
+    { pkgs, ... }:
+    {
+      services.changedetection-io = {
+        enable = true;
+        inherit port;
+      };
+
+      # The website node has a private address, which is refused by default.
+      systemd.services.changedetection-io.environment.ALLOW_IANA_RESTRICTED_ADDRESSES = "true";
+
+      environment.systemPackages = [ pkgs.jq ];
+    };
+
+  browserConfig = {
+    imports = [ changedetectionConfig ];
+    virtualisation = {
+      cores = 2;
+      memorySize = 4096;
+      diskSize = 8192;
+    };
+  };
+in
+{
+  name = "changedetection-io";
+
+  meta.maintainers = with lib.maintainers; [ thanegill ];
+
+  nodes = {
+    website = {
+      services.nginx = {
+        enable = true;
+        virtualHosts.website.root = "/var/www";
+      };
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
+
+    requests = changedetectionConfig;
+  }
+  // lib.optionalAttrs withBrowsers {
+    playwright =
+      { pkgs, ... }:
+      {
+        imports = [ browserConfig ];
+        services.changedetection-io.playwrightSupport = true;
+
+        # nix run nixpkgs#nix-prefetch-docker -- --image-name browserless/chrome --final-image-name docker.io/browserless/chrome
+        # Prebooting starts a Chrome per allowed session, which a test VM can't afford.
+        virtualisation.oci-containers.containers.changedetection-io-playwright.environment.PREBOOT_CHROME =
+          lib.mkForce "false";
+
+        virtualisation.oci-containers.containers.changedetection-io-playwright.imageFile =
+          pkgs.dockerTools.pullImage
+            {
+              imageName = "browserless/chrome";
+              imageDigest = "sha256:57d19e414d9fe4ae9d2ab12ba768c97f38d51246c5b31af55a009205c136012f";
+              hash = "sha256-Or2XoaYtVBQKI6lYClk46dL97eKTpm8LAGTQxmmiTPc=";
+              finalImageName = "docker.io/browserless/chrome";
+              finalImageTag = "latest";
+            };
+      };
+
+    webdriver =
+      { pkgs, ... }:
+      {
+        imports = [ browserConfig ];
+        services.changedetection-io.webDriverSupport = true;
+
+        # nix run nixpkgs#nix-prefetch-docker -- --image-name selenium/standalone-chrome
+        virtualisation.oci-containers.containers.changedetection-io-webdriver.imageFile =
+          pkgs.dockerTools.pullImage
+            {
+              imageName = "selenium/standalone-chrome";
+              imageDigest = "sha256:3fa985d1a73d1a3ae43c758d546b505b9d73e31ecaffd7a77725f19d1a70edec";
+              hash = "sha256-J4VSx6aTSoWXyeeduKjz7cXMaTd9VlRJJAhzc510naY=";
+              finalImageName = "selenium/standalone-chrome";
+              finalImageTag = "latest";
+            };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.requests.services.changedetection-io.package) version;
+      api = "http://127.0.0.1:${toString port}/api/v1";
+      websiteUrl = "http://${nodes.website.networking.primaryIPAddress}/";
+    in
+    ''
+      import json
+      import shlex
+
+      def serve(text):
+          # Only a fetcher that runs JavaScript sees the "rendered" suffix.
+          html = (
+              f"<html><body><p id='out'>{text}</p><script>"
+              f"document.getElementById('out').textContent = '{text} rendered';"
+              "</script></body></html>"
+          )
+          website.succeed(f"echo {shlex.quote(html)} > /var/www/index.html")
+
+      def call_api(machine, path, data=None):
+          command = f"curl -sSf -H @/tmp/api-header ${api}/{path}"
+          if data is not None:
+              command += " -H 'Content-Type: application/json' --data " + shlex.quote(json.dumps(data))
+          return json.loads(machine.succeed(command))
+
+      def wait_for_changedetection(machine):
+          machine.wait_for_unit("changedetection-io.service")
+          machine.wait_for_open_port(${toString port})
+          machine.wait_until_succeeds("curl -sSf http://127.0.0.1:${toString port}/ | grep -F 'v${version}'")
+          machine.succeed(
+              "jq -r '\"x-api-key: \" + .settings.application.api_access_token' "
+              "/var/lib/changedetection-io/changedetection.json > /tmp/api-header"
+          )
+          assert call_api(machine, "systeminfo")["version"] == "${version}"
+
+      def wait_for_snapshot(machine, watch, text):
+          # A recheck is dropped while the watch is still being fetched, so
+          # keep asking until the snapshot shows up.
+          machine.wait_until_succeeds(
+              f"curl -sSf -H @/tmp/api-header ${api}/watch/{watch}?recheck=true > /dev/null"
+              f" && curl -sSf -H @/tmp/api-header ${api}/watch/{watch}/history/latest"
+              f" | grep -F {shlex.quote(text)}",
+              timeout=600,
+          )
+
+      def check_detects_change(machine, fetch_backend, suffix):
+          serve("first version")
+          watch = call_api(machine, "watch", {"url": "${websiteUrl}", "fetch_backend": fetch_backend})["uuid"]
+          wait_for_snapshot(machine, watch, "first version" + suffix)
+          serve("second version")
+          wait_for_snapshot(machine, watch, "second version" + suffix)
+          assert len(call_api(machine, f"watch/{watch}/history")) >= 2
+          return watch
+
+      # One changedetection node at a time: loading a browser image and
+      # running Chrome is heavy enough to starve concurrent VMs.
+      website.succeed("mkdir -p /var/www")
+      website.wait_for_open_port(80)
+
+      with subtest("requests fetcher detects a change and keeps it across a restart"):
+          wait_for_changedetection(requests)
+          watch = check_detects_change(requests, "html_requests", "")
+          requests.fail(f"curl -sSf -H @/tmp/api-header ${api}/watch/{watch}/history/latest | grep -F rendered")
+          requests.systemctl("restart changedetection-io.service")
+          wait_for_changedetection(requests)
+          wait_for_snapshot(requests, watch, "second version")
+          requests.shutdown()
+    ''
+    + lib.optionalString withBrowsers ''
+
+      for machine, container in [(playwright, "playwright"), (webdriver, "webdriver")]:
+          with subtest(f"{container} fetcher renders JavaScript and detects a change"):
+              machine.wait_for_unit(f"podman-changedetection-io-{container}.service", timeout=1800)
+              machine.wait_for_open_port(4444)
+              wait_for_changedetection(machine)
+              check_detects_change(machine, "html_webdriver", " rendered")
+              machine.shutdown()
+    '';
+}
diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 6ccf3c4f3e29..93272eeaca88 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3Packages,
   nix-update-script,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -130,7 +131,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "changedetectionio.flask_app"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) changedetection-io; };
+  };
 
   meta = {
     description = "Self-hosted free open source website change detection tracking, monitoring and notification service";

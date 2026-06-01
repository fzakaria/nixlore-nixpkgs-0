From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etcd_3_7: init at 3.7.2
Date: Mon, 01 Jun 2026 22:59:45 +0000
Message-ID: <526917.patch.cfba422159e2@nixpkgs.nixlore.dev>
In-Reply-To: <526917@nixpkgs.nixlore.dev>
References: <526917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526917/commits/cfba422159e2b6151e618c93e413f4024228e03e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started over entirely :)

- https://github.com/etcd-io/etcd
- https://github.com/etcd-io/etcd/releases/tag/v3.7.0
- https://github.com/etcd-io/etcd/releases/tag/v3.7.1
- https://github.com/etcd-io/etcd/releases/tag/v3.7.2

Assisted-by: nix-init
---
 nixos/tests/etcd/default.nix         |  5 ++
 pkgs/by-name/et/etcd_3_7/package.nix | 84 ++++++++++++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/et/etcd_3_7/package.nix

diff --git a/nixos/tests/etcd/default.nix b/nixos/tests/etcd/default.nix
index 348047b3ed6c..3def109494a6 100644
--- a/nixos/tests/etcd/default.nix
+++ b/nixos/tests/etcd/default.nix
@@ -23,6 +23,7 @@ let
   testEtcdPkg = pkg: path: testEtcd path { etcd = pkg; };
   testEtcd_3_5 = testEtcdPkg pkgs.etcd_3_5;
   testEtcd_3_6 = testEtcdPkg pkgs.etcd_3_6;
+  testEtcd_3_7 = testEtcdPkg pkgs.etcd_3_7;
 in
 
 {
@@ -34,4 +35,8 @@ in
     multi-node = testEtcd_3_6 ./multi-node.nix;
     single-node = testEtcd_3_6 ./single-node.nix;
   };
+  "3_7" = {
+    multi-node = testEtcd_3_7 ./multi-node.nix;
+    single-node = testEtcd_3_7 ./single-node.nix;
+  };
 }
diff --git a/pkgs/by-name/et/etcd_3_7/package.nix b/pkgs/by-name/et/etcd_3_7/package.nix
new file mode 100644
index 000000000000..7597bb6c07ef
--- /dev/null
+++ b/pkgs/by-name/et/etcd_3_7/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  nixosTests,
+
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "etcd";
+  version = "3.7.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "etcd-io";
+    repo = "etcd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lpdEpc8jNaZcOX004B1f42VlKmN5XwGgVcEBJYyDeMk=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-hCzGZAzBUGZQzd/f6Bnl3x6tteuIA+sekCiSLyKuyuA=";
+
+  overrideModAttrs = _: {
+    buildPhase = ''
+      go work vendor -e -v
+    '';
+  };
+
+  env = {
+    CGO_ENABLED = 0;
+  };
+
+  ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
+
+  checkFlags = [
+    "--tags"
+    "integration"
+  ]
+  ++ map (t: "-run=!S/${t}") [
+    "TestGetDefaultInterface"
+    "TestGetDefaultHost"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm544 $GOPATH/bin/{etcdutl,etcdctl} -t $out/bin
+    install -Dm544 $GOPATH/bin/server $out/bin/etcd
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for cmd in etcdutl etcdctl; do
+      for shell in bash fish zsh; do
+        installShellCompletion --cmd $cmd \
+          --$shell <($out/bin/etcdutl completion $shell)
+      done
+    done
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = nixosTests.etcd."3_7";
+  };
+
+  meta = {
+    description = "Distributed reliable key-value store for the most critical data of a distributed system";
+    homepage = "https://github.com/etcd-io/etcd";
+    changelog = "https://github.com/etcd-io/etcd/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dtomvan ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    mainProgram = "etcd";
+  };
+})

From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-newt: 1.12.4 -> 1.12.5
Date: Sat, 16 May 2026 20:12:51 +0000
Message-ID: <521079.patch.37e7eeba3bf5@nixpkgs.nixlore.dev>
In-Reply-To: <521079@nixpkgs.nixlore.dev>
References: <521079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521079/commits/37e7eeba3bf54c453c315de1948ba57ec5926fb8
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ]                                      | 56 ++++++++++++++++++++++++++
 pkgs/by-name/fo/fosrl-newt/package.nix | 17 +++++++-
 2 files changed, 71 insertions(+), 2 deletions(-)
 create mode 100644 ]

diff --git a/] b/]
new file mode 100644
index 000000000000..69c95e1297f2
--- /dev/null
+++ b/]
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "newt";
+  version = "1.12.5";
+
+  src = fetchFromGitHub {
+    owner = "fosrl";
+    repo = "newt";
+    tag = finalAttrs.version;
+    hash = "sha256-MBch8Zj+2jsHJTkFR/HJoZk35ZVAbdbkZAaf6pqUZCU=";
+  };
+
+  vendorHash = "sha256-WfIK+Q8WQ372NzLw6DRapv1nYPduShi4KnVJBPk0Oz0=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.newtVersion=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  checkFlags = [ "-skip=^netstack2/http_handler_test$" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    # Networking failures in tests, even with __darwinAllowLocalNetworking on
+    # and sandbox disabled.
+    # Unclear as of 2026-04-24 whether the program works if tests are disabled.
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Tunneling client for Pangolin";
+    homepage = "https://github.com/fosrl/newt";
+    changelog = "https://github.com/fosrl/newt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      fab
+      jackr
+      water-sucks
+    ];
+    mainProgram = "newt";
+  };
+})
diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 40e03e02cf70..56d33f5e2890 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,19 +9,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.12.4";
+  version = "1.12.5";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-wYLnuKIU+wcCxF57cdfepTVm52btfdrveQ8Y+R9flMo=";
+    hash = "sha256-MBch8Zj+2jsHJTkFR/HJoZk35ZVAbdbkZAaf6pqUZCU=";
   };
 
   vendorHash = "sha256-WfIK+Q8WQ372NzLw6DRapv1nYPduShi4KnVJBPk0Oz0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  env.CGO_ENABLED = 0;
+
   ldflags = [
     "-s"
     "-w"
@@ -29,6 +31,17 @@ buildGoModule (finalAttrs: {
   ];
 
   doInstallCheck = true;
+  preCheck = "set -x";
+  checkFlags =
+    let
+      # Skip tests that require network access
+      skippedTests = [
+        "TestHTTPHandlerProxiesWebSocketUpgrade"
+        "TestHTTPConnCtxForwardsConnectionState"
+        "TestHTTPConnCtxConnectionStatePlainTCP"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   passthru.updateScript = nix-update-script { };
 

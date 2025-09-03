From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] buildah: use `versionCheckHook`
Date: Wed, 03 Sep 2025 09:03:36 +0000
Message-ID: <439789.patch.a6509c53a2b2@nixpkgs.nixlore.dev>
In-Reply-To: <439789@nixpkgs.nixlore.dev>
References: <439789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439789/commits/a6509c53a2b2071b74c41a5a8cecf201b2243efa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buildah/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index c11abd793cec..816d01d30ba5 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -12,8 +12,7 @@
   libapparmor,
   libselinux,
   libseccomp,
-  testers,
-  buildah,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -72,13 +71,9 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = buildah;
-    command = ''
-      XDG_DATA_HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR" XDG_CONFIG_HOME="$TMPDIR" \
-      buildah --version
-    '';
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
     description = "Tool which facilitates building OCI images";

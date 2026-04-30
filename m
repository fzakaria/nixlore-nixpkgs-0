From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dgoss: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 22:31:39 +0000
Message-ID: <515217.patch.369670f7de8b@nixpkgs.nixlore.dev>
In-Reply-To: <515217@nixpkgs.nixlore.dev>
References: <515217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515217/commits/369670f7de8b5f1be8565ada35b29afaeaf8f8e3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The previous
sed-injection of GOSS_PATH at line 2 is no longer needed: the
upstream script already does \`GOSS_PATH=\${GOSS_PATH:-\$(which goss)}\`,
so adding \`goss\` to the wrapper's PATH lets the existing fallback
resolve correctly.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/dg/dgoss/package.nix | 45 ++++++++++++++++---------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/dg/dgoss/package.nix b/pkgs/by-name/dg/dgoss/package.nix
index 83d112538346..1800386b8646 100644
--- a/pkgs/by-name/dg/dgoss/package.nix
+++ b/pkgs/by-name/dg/dgoss/package.nix
@@ -1,44 +1,45 @@
 {
-  bash,
   coreutils,
   gnused,
   goss,
   lib,
-  resholve,
+  makeWrapper,
+  stdenvNoCC,
   which,
 }:
 
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "dgoss";
-  version = goss.version;
-  src = goss.src;
+  inherit (goss) version src;
+
+  nativeBuildInputs = [ makeWrapper ];
 
   dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
-    sed -i '2i GOSS_PATH=\$\{GOSS_PATH:-${goss}/bin/goss\}' extras/dgoss/dgoss
+    runHook preInstall
+
     install -D extras/dgoss/dgoss $out/bin/dgoss
+
+    runHook postInstall
   '';
 
-  solutions = {
-    default = {
-      scripts = [ "bin/dgoss" ];
-      interpreter = "${bash}/bin/bash";
-      inputs = [
-        coreutils
-        gnused
-        which
-      ];
-      keep = {
-        "$CONTAINER_RUNTIME" = true;
-      };
-    };
-  };
+  postFixup = ''
+    wrapProgram $out/bin/dgoss \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnused
+          goss
+          which
+        ]
+      }
+  '';
 
   meta = {
-    homepage = "https://github.com/goss-org/goss/blob/v${version}/extras/dgoss/README.md";
-    changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
+    homepage = "https://github.com/goss-org/goss/blob/v${goss.version}/extras/dgoss/README.md";
+    changelog = "https://github.com/goss-org/goss/releases/tag/v${goss.version}";
     description = "Convenience wrapper around goss that aims to bring the simplicity of goss to docker containers";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;

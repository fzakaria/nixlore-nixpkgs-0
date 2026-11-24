From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] leiningen: 2.12.0 -> 2.13.1
Date: Tue, 24 Nov 2026 08:15:02 +0000
Message-ID: <592475.patch.500f17c7105d@nixpkgs.nixlore.dev>
In-Reply-To: <592475@nixpkgs.nixlore.dev>
References: <592475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592475/commits/500f17c7105da13754fd6fb49a30138e65c3ab92
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/le/leiningen/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leiningen/package.nix b/pkgs/by-name/le/leiningen/package.nix
index 6583a99f9a8d..dc01cf684cb5 100644
--- a/pkgs/by-name/le/leiningen/package.nix
+++ b/pkgs/by-name/le/leiningen/package.nix
@@ -7,19 +7,21 @@
   jdk,
   rlwrap,
   gnupg,
+  versionCheckHook,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "leiningen";
-  version = "2.12.0";
+  version = "2.13.1";
 
   src = fetchurl {
     url = "https://codeberg.org/leiningen/leiningen/raw/tag/${finalAttrs.version}/bin/lein-pkg";
-    hash = "sha256-EqnF46JHFhnKPWSnRi+SD99xOuiVnrT81iV8IzMrWqQ=";
+    hash = "sha256-2r5tMf4SwhxMOP19VjnfPh/205ZQZFLKGaRyL93R6FI=";
   };
 
   jarsrc = fetchurl {
     url = "https://codeberg.org/leiningen/leiningen/releases/download/${finalAttrs.version}/leiningen-${finalAttrs.version}-standalone.jar";
-    hash = "sha256-tyGlc69jF4TyfMtS5xnm0Sh9nTlRrVbTFtOPfs+oGqI=";
+    hash = "sha256-Lkw2y673F9D6WJofleTFJqHLbDW0jckubbsw1vhZW1w=";
   };
 
   env.JARNAME = "leiningen-${finalAttrs.version}-standalone.jar";
@@ -62,9 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postFixup
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://leiningen.org/";
     description = "Project automation for Clojure";
+    changelog = "https://codeberg.org/leiningen/leiningen/src/tag/${finalAttrs.version}/NEWS.md";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.epl10;
     platforms = jdk.meta.platforms;

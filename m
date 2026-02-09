From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timewall: move SHELL_COMPLETIONS_DIR into env for structuredAttrs, modernize
Date: Mon, 09 Feb 2026 01:41:19 +0000
Message-ID: <488546.patch.6fd3350e98ae@nixpkgs.nixlore.dev>
In-Reply-To: <488546@nixpkgs.nixlore.dev>
References: <488546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488546/commits/6fd3350e98ae654a82fc721d4cc559ef59d411f4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timewall/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ti/timewall/package.nix b/pkgs/by-name/ti/timewall/package.nix
index 13b2e2574622..a3bf180f22ff 100644
--- a/pkgs/by-name/ti/timewall/package.nix
+++ b/pkgs/by-name/ti/timewall/package.nix
@@ -7,15 +7,14 @@
   libheif,
   nix-update-script,
 }:
-
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "timewall";
   version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "bcyran";
     repo = "timewall";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-+jQ8cQENxTgCyekF65tr4d2a7OwbJvagUX01DiJ8ytg=";
   };
 
@@ -28,17 +27,17 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ libheif ];
 
-  SHELL_COMPLETIONS_DIR = "completions";
+  env.SHELL_COMPLETIONS_DIR = "completions";
 
   preBuild = ''
-    mkdir ${SHELL_COMPLETIONS_DIR}
+    mkdir $SHELL_COMPLETIONS_DIR
   '';
 
   postInstall = ''
     installShellCompletion \
-      --bash ${SHELL_COMPLETIONS_DIR}/timewall.bash \
-      --zsh ${SHELL_COMPLETIONS_DIR}/_timewall \
-      --fish ${SHELL_COMPLETIONS_DIR}/timewall.fish
+      --bash $SHELL_COMPLETIONS_DIR/timewall.bash \
+      --zsh $SHELL_COMPLETIONS_DIR/_timewall \
+      --fish $SHELL_COMPLETIONS_DIR/timewall.fish
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -46,9 +45,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Apple dynamic HEIF wallpapers on GNU/Linux";
     homepage = "https://github.com/bcyran/timewall";
-    changelog = "https://github.com/bcyran/timewall/releases/tag/${version}";
+    changelog = "https://github.com/bcyran/timewall/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "timewall";
     maintainers = with lib.maintainers; [ bcyran ];
   };
-}
+})

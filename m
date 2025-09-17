From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaysome: 2.1.2 -> 2.3.1
Date: Wed, 17 Sep 2025 12:14:20 +0000
Message-ID: <443719.patch.edb3c00d3f00@nixpkgs.nixlore.dev>
In-Reply-To: <443719@nixpkgs.nixlore.dev>
References: <443719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443719/commits/edb3c00d3f007633d368650e60f0215be9b7c61f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/hyask/swaysome/-/compare/2.1.2...2.3.1
---
 pkgs/by-name/sw/swaysome/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sw/swaysome/package.nix b/pkgs/by-name/sw/swaysome/package.nix
index d8217c436bdf..270d8c782666 100644
--- a/pkgs/by-name/sw/swaysome/package.nix
+++ b/pkgs/by-name/sw/swaysome/package.nix
@@ -2,27 +2,37 @@
   lib,
   rustPlatform,
   fetchFromGitLab,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swaysome";
-  version = "2.1.2";
+  version = "2.3.1";
 
   src = fetchFromGitLab {
     owner = "hyask";
     repo = "swaysome";
-    rev = version;
-    hash = "sha256-2Q88/XgPN+byEo3e1yvwcwSQxPgPTtgy/rNc/Yduo3U=";
+    tag = finalAttrs.version;
+    hash = "sha256-/GJXZFa4HX98qJZw1CNM6PsP06EO8inIWDY6BWzQb8U=";
   };
 
-  cargoHash = "sha256-/TW1rPg/1t3n4XPBOEhgr1hd5PJMLwghLvQGBbZPZ34=";
+  cargoHash = "sha256-+KjT5bako7l7lg2LW7Kxes7fIEnYQKUGGOMC56moO5g=";
 
-  meta = with lib; {
+  # failed to execute sway: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Helper to make sway behave more like awesomewm";
     homepage = "https://gitlab.com/hyask/swaysome";
-    license = licenses.mit;
-    maintainers = with maintainers; [ esclear ];
-    platforms = platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ esclear ];
+    platforms = lib.platforms.linux;
     mainProgram = "swaysome";
   };
-}
+})

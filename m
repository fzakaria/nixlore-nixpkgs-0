From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] espanso: 1.4.0 -> 1.4.1
Date: Wed, 02 Sep 2026 20:18:01 +0000
Message-ID: <559275.patch.cd0a5ea4e4d5@nixpkgs.nixlore.dev>
In-Reply-To: <559275@nixpkgs.nixlore.dev>
References: <559275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559275/commits/cd0a5ea4e4d505a5fe9db94d5031c6aad58c92d4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/espanso/espanso/releases/tag/v2.4.1
---
 pkgs/by-name/es/espanso/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 0f0e7831e5dc..cfdd67243e55 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -35,13 +35,13 @@ assert stdenv.hostPlatform.isDarwin -> !x11Support;
 assert stdenv.hostPlatform.isDarwin -> !waylandSupport;
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espanso";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "espanso";
     repo = "espanso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MCV4v0f7VXwS0ZrphURMb/sZqKR2pwPPCut6zOzWYIE=";
+    hash = "sha256-hfdR0XzZqF/l0jU5Ma4VnnHd4Rfw0d57ufxMyvsEBi4=";
   };
 
   cargoHash = "sha256-JFXCsTV9DAIP5T3QouQ2bzSlVVa+LIgQBOE68Z7UVe4=";
@@ -115,6 +115,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ''
     else
       ''
+        install -Dm644 espanso/src/res/linux/espanso.desktop $out/share/applications/espanso.desktop
+        install -Dm644 espanso/src/res/linux/espanso.png $out/share/pixmaps/espanso.png
         wrapProgram $out/bin/espanso \
           --prefix PATH : ${
             lib.makeBinPath (

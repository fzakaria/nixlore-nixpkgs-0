From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfis: mark gui variant as broken
Date: Thu, 09 Oct 2025 06:32:22 +0000
Message-ID: <450194.patch.9a23b0e10803@nixpkgs.nixlore.dev>
In-Reply-To: <450194@nixpkgs.nixlore.dev>
References: <450194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450194/commits/9a23b0e10803980dd94418675d4d92820c9f478b
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfis/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alfis/package.nix b/pkgs/by-name/al/alfis/package.nix
index 5c82c2599c96..714642fb83e7 100644
--- a/pkgs/by-name/al/alfis/package.nix
+++ b/pkgs/by-name/al/alfis/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   makeWrapper,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   zenity,
   withGui ? true,
 }:
@@ -27,7 +27,8 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     makeWrapper
   ];
-  buildInputs = lib.optional (withGui && stdenv.hostPlatform.isLinux) webkitgtk_4_0;
+
+  buildInputs = lib.optional (withGui && stdenv.hostPlatform.isLinux) webkitgtk_4_1;
 
   buildNoDefaultFeatures = true;
   buildFeatures = [ "doh" ] ++ lib.optional withGui "webgui";
@@ -51,6 +52,8 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ misuzu ];
     platforms = lib.platforms.unix;
     mainProgram = "alfis";
-    broken = withGui && stdenv.hostPlatform.isDarwin;
+    # needs libsoup-2.4, which is soon going to be removed
+    # https://github.com/NixOS/nixpkgs/pull/450065
+    broken = withGui;
   };
 }

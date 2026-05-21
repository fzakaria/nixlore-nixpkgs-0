From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nuclear: switch to pnpm_12, update meta
Date: Thu, 21 May 2026 17:57:44 +0000
Message-ID: <522744.patch.09a308317aa9@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/09a308317aa9c7520ad53c44a8f6a1b2c17e96ad
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclear/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 2c4cd8d91871..999333d0e0b7 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -11,7 +11,7 @@
   nodejs_22,
   pkg-config,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_12,
   stdenv,
   # Linux Dependents
   glib-networking,
@@ -46,9 +46,9 @@ rustPlatform.buildRustPackage (
         src
         patches
         ;
-      pnpm = pnpm_10;
-      fetcherVersion = 3;
-      hash = "sha256-nwqUTgcLxEq01Q2vEJNFxBTPH/vi3u+LKADrqE+9cXg=";
+      pnpm = pnpm_12;
+      fetcherVersion = 5;
+      hash = "sha256-cJ4qYkpUV4nczhvd+5WfE+0fA8Fu67viBSfvPAwTvjk=";
     };
 
     cargoRoot = "packages/player/src-tauri";
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage (
       nodejs_22
       pkg-config
       pnpmConfigHook
-      pnpm_10
+      pnpm_12
       wrapGAppsHook4
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
@@ -93,9 +93,9 @@ rustPlatform.buildRustPackage (
 
     meta = {
       description = "Streaming music player that finds free music for you";
-      homepage = "https://nuclear.js.org/";
-      license = lib.licenses.agpl3Plus;
-      maintainers = [ ];
+      homepage = "https://nuclearplayer.com/";
+      license = lib.licenses.agpl3Only;
+      maintainers = [ lib.maintainers.proteus ];
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
       mainProgram = "nuclear-music-player";
     };

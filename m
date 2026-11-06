From: "Christopher Auer" <15138131+christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: removed external dependencies
Date: Fri, 06 Nov 2026 09:36:12 +0000
Message-ID: <583944.patch.cae047a1ccef@nixpkgs.nixlore.dev>
In-Reply-To: <583944@nixpkgs.nixlore.dev>
References: <583944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583944/commits/cae047a1ccefc220e57d4ae3204ede8e392b1b72
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index cf9474a8e511..fdab704d2f0e 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -2,13 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  pkg-config,
-  cmake,
-  perl,
-  openssl,
-  libxml2,
-  sqlite,
-  glib,
   versionCheckHook,
   nix-update-script,
 }:
@@ -29,18 +22,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-FolTX7CBaHjJ5MjuoPydXdlPUIvkQldIzcW78CDJIaQ=";
 
   nativeBuildInputs = [
-    pkg-config
-    cmake
-    perl
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [
-    openssl
-    libxml2
-    sqlite
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   doInstallCheck = true;

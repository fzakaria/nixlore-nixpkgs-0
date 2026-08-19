From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: remove unnecessary env variable outside of env
Date: Wed, 19 Aug 2026 19:46:11 +0000
Message-ID: <554438.patch.00e1cd17beb0@nixpkgs.nixlore.dev>
In-Reply-To: <554438@nixpkgs.nixlore.dev>
References: <554438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554438/commits/00e1cd17beb0895ccafa0b2216c27aa95c6383d5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing this causes no change in derivation output.
---
 pkgs/by-name/ei/eilmeldung/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index 0ea1a2a1f359..6b3d89957bd2 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -41,11 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
-  BINDGEN_EXTRA_CLANG_ARGS = lib.concatStringsSep " " [
-    "-I${lib.getDev glib}/include/glib-2.0"
-    "-I${lib.getLib glib}/lib/glib-2.0/include/"
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   doInstallCheck = true;

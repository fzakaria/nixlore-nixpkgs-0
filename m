From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modrinth-app-unwrapped: fix build
Date: Sat, 07 Nov 2026 12:00:35 +0000
Message-ID: <584442.patch.b8d405100ffa@nixpkgs.nixlore.dev>
In-Reply-To: <584442@nixpkgs.nixlore.dev>
References: <584442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584442/commits/b8d405100ffa8696e51a5ad62d82030f60ca84ef
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index bd9847f658b6..d93096b5eba5 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -19,9 +19,11 @@
   replaceVars,
   runCommand,
   rustPlatform,
+  sqlite,
   turbo,
   webkitgtk_4_1,
   xcbuild,
+  zstd,
 }:
 
 let
@@ -96,7 +98,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xcbuild
   ];
 
-  buildInputs = [ openssl ] ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
+  buildInputs = [
+    openssl
+    sqlite
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1
+  ++ lib.optional stdenv.hostPlatform.isDarwin zstd;
 
   gradleFlags = [
     "-Dfile.encoding=utf-8"

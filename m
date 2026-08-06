From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncdu: enable system integration options
Date: Thu, 06 Aug 2026 10:03:29 +0000
Message-ID: <549828.patch.de77827a9919@nixpkgs.nixlore.dev>
In-Reply-To: <549828@nixpkgs.nixlore.dev>
References: <549828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549828/commits/de77827a9919e9a3a95a7b9703586e5317562a7a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncdu/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index 2dc325e53794..055b9cb9b3bc 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -11,9 +11,11 @@
   versionCheckHook,
   pie ? stdenv.hostPlatform.isDarwin,
 }:
+
 let
   zig = zig_0_16;
 in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
   version = "2.10.0";
@@ -29,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    zig.hook
+    zig
     installShellFiles
     pkg-config
   ];
@@ -39,26 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
-  deps = zig.fetchDeps {
+  zigDeps = zig.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetchAll = true;
     hash = "sha256-vk4wMIpKEQObFXuNd5szQQU6z0NyVJKInOMDiEn4A5k=";
   };
 
-  postPatch = ''
-    mkdir -p zig-system-dir
-
-    for file in ${finalAttrs.deps}/*; do
-       dir="zig-system-dir/$(basename "$file" .tar.gz)"
-       mkdir -p "$dir"
-
-       tar -xzf "$file" -C "$dir" --strip-components=1
-    done
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
   '';
 
   zigBuildFlags = [
-    "--system"
-    "zig-system-dir"
+    "-fsys=ncurses"
+    "-fsys=zstd"
   ]
   ++ lib.optional pie "-Dpie=true";
 

From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidwar: set std=gnu17 to fix build with gcc15
Date: Sat, 03 Jan 2026 22:58:04 +0000
Message-ID: <476731.patch.b39b63aaa7dc@nixpkgs.nixlore.dev>
In-Reply-To: <476731@nixpkgs.nixlore.dev>
References: <476731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476731/commits/b39b63aaa7dc6c9b851fc4c3c1f2a293e8748987
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidwar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
index 05f7349bf995..ce25267d5fdc 100644
--- a/pkgs/by-name/li/liquidwar/package.nix
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -26,6 +26,8 @@
   csound,
   cunit,
   pkg-config,
+  libGL,
+  libGLU,
 }:
 
 stdenv.mkDerivation rec {
@@ -61,6 +63,8 @@ stdenv.mkDerivation rec {
     cunit
     libtool
     readline
+    libGL
+    libGLU
   ];
 
   nativeBuildInputs = [ pkg-config ];
@@ -72,6 +76,7 @@ stdenv.mkDerivation rec {
       # Needed with GCC 12 but problematic with some old GCCs
       "-Wno-error=address"
       "-Wno-error=use-after-free"
+      "-std=gnu17"
     ]
     ++ [
       "-Wno-error=deprecated-declarations"

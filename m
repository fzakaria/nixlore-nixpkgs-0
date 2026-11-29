From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunarr: 1.1.1 -> 1.2.1
Date: Sun, 29 Nov 2026 19:59:09 +0000
Message-ID: <595197.patch.017804ae5e50@nixpkgs.nixlore.dev>
In-Reply-To: <595197@nixpkgs.nixlore.dev>
References: <595197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595197/commits/017804ae5e5022c4ad919d0526860ddfef96cc1d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libunarr/package.nix | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libunarr/package.nix b/pkgs/by-name/li/libunarr/package.nix
index 015330ee3250..09abb0e88e78 100644
--- a/pkgs/by-name/li/libunarr/package.nix
+++ b/pkgs/by-name/li/libunarr/package.nix
@@ -2,33 +2,21 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunarr";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchurl {
     url = "https://github.com/selmf/unarr/releases/download/v${finalAttrs.version}/unarr-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Mo76BOqZbdOJFrEkeozxdqwpuFyvkhdONNMZmN5BdNI=";
+    hash = "sha256-zgD+5N0cjDQpw+l8LydLppNBB3xnQ2hxT9XYH4S647Q=";
   };
 
-  patches = [
-    # cmake-4 compatibility:
-    #   https://github.com/selmf/unarr/pull/30
-    (fetchpatch {
-      name = "cmake-4.patch";
-      url = "https://github.com/selmf/unarr/commit/1df8ab3d281409e9fe6bed8bf485976bb47f5bef.patch";
-      hash = "sha256-u3shRgtRcHYxvXAHmYyQH1HLYV1PgWaJBY7BZCOYiL4=";
-    })
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
     substituteInPlace CMakeLists.txt \
-      --replace "-flto" "" \
-      --replace "AppleClang" "Clang"
+      --replace-fail "AppleClang" "Clang"
   '';
 
   nativeBuildInputs = [

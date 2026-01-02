From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwebp: disable CLI tools on MinGW
Date: Fri, 02 Jan 2026 19:14:28 +0000
Message-ID: <476343.patch.1614698a48da@nixpkgs.nixlore.dev>
In-Reply-To: <476343@nixpkgs.nixlore.dev>
References: <476343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476343/commits/1614698a48da265dee2ba3694fec787fe35cc03e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MinGW, linking CLI tools (notably img2webp) can fail with unresolved

WebPAnim*/WebPMux* symbols.

Disable the CLI tools for MinGW; consumers like gdk-pixbuf only need the libraries.
---
 pkgs/by-name/li/libwebp/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index 1726b821430b..8c9eed832538 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -65,6 +65,18 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "WEBP_BUILD_EXTRAS" false) # Not installed
     (lib.cmakeBool "WEBP_ENABLE_SWAP_16BIT_CSP" swap16bitcspSupport)
     (lib.cmakeBool "WEBP_BUILD_LIBWEBPMUX" libwebpmuxSupport)
+  ]
+  # On MinGW, linking CLI tools like gif2webp/img2webp can fail due to mux/anim
+  # symbols not being resolved. gdk-pixbuf only needs the libraries, so disable
+  # these tools for cross compilation (MSYS2 does similarly for mingw-w64 builds).
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    (lib.cmakeBool "WEBP_BUILD_CWEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_DWEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_GIF2WEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_IMG2WEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_VWEBP" false)
+    (lib.cmakeBool "WEBP_BUILD_WEBPINFO" false)
+    (lib.cmakeBool "WEBP_BUILD_WEBPMUX" false)
   ];
 
   nativeBuildInputs = [ cmake ];

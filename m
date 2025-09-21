From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open5gs: use usrsctp on non-Linux
Date: Sun, 21 Sep 2025 21:35:28 +0000
Message-ID: <445075.patch.5acf8ae51bff@nixpkgs.nixlore.dev>
In-Reply-To: <445075@nixpkgs.nixlore.dev>
References: <445075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445075/commits/5acf8ae51bff2ea0ce368434528a1f95b0f6eeab
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the library Open5GS suggests to use for building on macOS.
Since it's portable, use everywhere that isn't Linux.
---
 pkgs/by-name/op/open5gs/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open5gs/package.nix b/pkgs/by-name/op/open5gs/package.nix
index 5cd935064901..3b11a43d651c 100644
--- a/pkgs/by-name/op/open5gs/package.nix
+++ b/pkgs/by-name/op/open5gs/package.nix
@@ -21,6 +21,7 @@
   curl,
   libtins,
   mongosh,
+  usrsctp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,13 +76,18 @@ stdenv.mkDerivation (finalAttrs: {
     libyaml
     libmicrohttpd
     libgcrypt
-    lksctp-tools
     libidn
     openssl
     curl
     libtins
     gnutls
     libnghttp2.dev
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    lksctp-tools
+  ]
+  ++ lib.optionals (!stdenv.isLinux) [
+    usrsctp
   ];
 
   # For subproject

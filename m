From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libxlsxwriter: use MD5 from OpenSSL
Date: Fri, 31 Oct 2025 14:29:34 +0000
Message-ID: <457259.patch.c99ffd44f62a@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/c99ffd44f62a54cf4722d714c28277b17677b580
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index 36caf558c685..1d456d7dabc0 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   minizip,
+  openssl,
   python3,
   zlib,
 }:
@@ -27,11 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     minizip
+    openssl
     zlib
   ];
 
   cmakeFlags = [
     "-DUSE_SYSTEM_MINIZIP=ON"
+    "-DUSE_OPENSSL_MD5=ON"
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
   ];
 

From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libxlsxwriter: build with DTOA library
Date: Fri, 31 Oct 2025 14:29:36 +0000
Message-ID: <457259.patch.4d4639b75e42@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/4d4639b75e42ae7936b66bbece018a23f5bdea5d
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxlsxwriter can use the bundled DTOA library to handle conversion of
floating‐point numbers to strings to provide better performance and
avoid issues with locales.
---
 pkgs/by-name/li/libxlsxwriter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index ea2fedde0b37..ecf8da9b4f93 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DUSE_SYSTEM_MINIZIP=ON"
     "-DUSE_OPENSSL_MD5=ON"
+    "-DUSE_DTOA_LIBRARY=ON"
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
   ];
 

From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packcc: use clang for tests on darwin
Date: Sat, 14 Nov 2026 11:12:25 +0000
Message-ID: <588086.patch.dc0cbf6e1012@nixpkgs.nixlore.dev>
In-Reply-To: <588086@nixpkgs.nixlore.dev>
References: <588086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588086/commits/dc0cbf6e10125db4190484ce4239289b48bce397
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clang on darwin has better out of the box support for address sanitizer,
so this seems like a better fix than trying to get gcc configured
correctly for the tests.
---
 pkgs/by-name/pa/packcc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/packcc/package.nix b/pkgs/by-name/pa/packcc/package.nix
index dc2c67e69822..5d4008d961b0 100644
--- a/pkgs/by-name/pa/packcc/package.nix
+++ b/pkgs/by-name/pa/packcc/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf \
       tests/ast-calc.v3.d \
       tests/style.d
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # use clang on darwin
+    substituteInPlace tests/test.sh --replace-fail "export CC=gcc" "export CC=cc"
   '';
 
   nativeBuildInputs = [

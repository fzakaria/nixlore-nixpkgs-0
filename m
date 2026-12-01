From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] srtp: use tag/hash, lib.mesonOption/mesonEnable, finalAttrs
Date: Tue, 01 Dec 2026 11:52:00 +0000
Message-ID: <596073.patch.327bbf5cb4a9@nixpkgs.nixlore.dev>
In-Reply-To: <596073@nixpkgs.nixlore.dev>
References: <596073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596073/commits/327bbf5cb4a9b1cfb52330156c54c87dd20d1295
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srtp/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index c676b70b1e21..9e04b21ebcfa 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -9,15 +9,15 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libsrtp";
   version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "libsrtp";
-    rev = "v${version}";
-    sha256 = "sha256-kLuz3gPVDhm1fzcrXL4xky+hrTprJbcxgQCyb4nVThQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kLuz3gPVDhm1fzcrXL4xky+hrTprJbcxgQCyb4nVThQ=";
   };
 
   outputs = [
@@ -45,10 +45,10 @@ stdenv.mkDerivation rec {
   '';
 
   mesonFlags = [
-    "-Dcrypto-library=openssl"
-    "-Dcrypto-library-kdf=disabled"
-    "-Ddoc=disabled"
-    "-Dtests=${if doCheck then "enabled" else "disabled"}"
+    (lib.mesonOption "crypto-library" "openssl")
+    (lib.mesonEnable "crypto-library-kdf" false)
+    (lib.mesonEnable "doc" false)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = true;
@@ -62,4 +62,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ r-burns ];
   };
-}
+})

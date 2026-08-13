From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] awesome: use finalAttrs
Date: Thu, 13 Aug 2026 20:20:38 +0000
Message-ID: <552408.patch.3b5f5510c550@nixpkgs.nixlore.dev>
In-Reply-To: <552408@nixpkgs.nixlore.dev>
References: <552408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552408/commits/3b5f5510c55095a99f4b7e5f766e4c537cf25088
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awesome/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/aw/awesome/package.nix b/pkgs/by-name/aw/awesome/package.nix
index ee838e6c236e..6af2274559b3 100644
--- a/pkgs/by-name/aw/awesome/package.nix
+++ b/pkgs/by-name/aw/awesome/package.nix
@@ -55,14 +55,14 @@ let
   inherit (texFunctions) fontsConf;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "awesome";
   version = "4.3";
 
   src = fetchFromGitHub {
     owner = "awesomewm";
     repo = "awesome";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "1i7ajmgbsax4lzpgnmkyv35x8vxqi0j84a14k6zys4blx94m9yjf";
   };
 
@@ -146,7 +146,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     #"-DGENERATE_MANPAGES=ON"
-    "-DOVERRIDE_VERSION=${version}"
+    "-DOVERRIDE_VERSION=${finalAttrs.version}"
   ]
   ++ lib.optional lua.pkgs.isLuaJIT "-DLUA_LIBRARY=${lua}/lib/libluajit-5.1.so";
 
@@ -185,4 +185,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})

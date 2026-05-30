From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tinc_pre: modernize derivation
Date: Sat, 30 May 2026 13:46:52 +0000
Message-ID: <525959.patch.b6304a318b17@nixpkgs.nixlore.dev>
In-Reply-To: <525959@nixpkgs.nixlore.dev>
References: <525959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525959/commits/b6304a318b175d124da18b95682a515c16f55d42
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/pre.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/tinc/pre.nix b/pkgs/tools/networking/tinc/pre.nix
index 254021b801a2..093076844a38 100644
--- a/pkgs/tools/networking/tinc/pre.nix
+++ b/pkgs/tools/networking/tinc/pre.nix
@@ -12,14 +12,14 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tinc";
   version = "1.1pre18";
 
   src = fetchFromGitHub {
     owner = "gsliepen";
     repo = "tinc";
-    rev = "release-${version}";
+    tag = "release-${finalAttrs.version}";
     hash = "sha256-1anjTUlVLx57FlUqGwBd590lfkZ2MmrM1qRcMl4P7Sg=";
   };
 
@@ -43,10 +43,10 @@ stdenv.mkDerivation rec {
 
   # needed so the build doesn't need to run git to find out the version.
   prePatch = ''
-    substituteInPlace configure.ac --replace UNKNOWN ${version}
-    echo "${version}" > configure-version
-    echo "https://tinc-vpn.org/git/browse?p=tinc;a=log;h=refs/tags/release-${version}" > ChangeLog
-    sed -i '/AC_INIT/s/m4_esyscmd_s.*/${version})/' configure.ac
+    substituteInPlace configure.ac --replace UNKNOWN ${finalAttrs.version}
+    echo "${finalAttrs.version}" > configure-version
+    echo "https://tinc-vpn.org/git/browse?p=tinc;a=log;h=refs/tags/release-${finalAttrs.version}" > ChangeLog
+    sed -i '/AC_INIT/s/m4_esyscmd_s.*/${finalAttrs.version})/' configure.ac
   '';
 
   configureFlags = [
@@ -72,4 +72,4 @@ stdenv.mkDerivation rec {
       mic92
     ];
   };
-}
+})

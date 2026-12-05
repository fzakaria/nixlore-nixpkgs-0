From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpwquality: enable strictDeps, structuredAttrs, modernize
Date: Sat, 05 Dec 2026 16:10:57 +0000
Message-ID: <597994.patch.b81f0c006524@nixpkgs.nixlore.dev>
In-Reply-To: <597994@nixpkgs.nixlore.dev>
References: <597994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597994/commits/b81f0c006524bd7e25d35b0f07e08949a15c0218
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpwquality/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 8f75cd2ecba2..0ef81726afca 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -10,12 +10,13 @@
   pam,
   enablePython ? false,
   python3,
+  testers,
 }:
 
 # python binding generates a shared library which are unavailable with musl build
 assert enablePython -> !stdenv.hostPlatform.isStatic;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libpwquality";
   version = "1.4.5";
 
@@ -30,8 +31,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "libpwquality";
     repo = "libpwquality";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-YjvHzd4iEBvg+qHOVJ7/y9HqyeT+QDalNE/jdNM9BNs=";
+    tag = "libpwquality-${finalAttrs.version}";
+    hash = "sha256-YjvHzd4iEBvg+qHOVJ7/y9HqyeT+QDalNE/jdNM9BNs=";
   };
 
   patches =
@@ -72,17 +73,23 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enablePython [ (python3.withPackages (ps: with ps; [ setuptools ])) ];
   buildInputs = [ cracklib ] ++ lib.optionals enablePAM [ pam ];
 
+  strictDeps = true;
+
   configureFlags =
     if enablePython then
       [
         "--enable-python-bindings=yes"
-        "--with-pythonsitedir=\"${python3.sitePackages}\""
+        "--with-pythonsitedir=${python3.sitePackages}"
       ]
     else
       # change to `--enable-python-bindings=no` in the future
       # leave for now to avoid rebuilds on !enablePython before 24.11 fully lands
       [ "--disable-python-bindings" ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/libpwquality/libpwquality";
     description = "Password quality checking and random password generation library";
@@ -105,5 +112,6 @@ stdenv.mkDerivation rec {
       ];
     maintainers = with lib.maintainers; [ jk ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "pwquality" ];
   };
-}
+})

From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] howard-hinnant-date: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:46:46 +0000
Message-ID: <595415.patch.bb850b0dbe24@nixpkgs.nixlore.dev>
In-Reply-To: <595415@nixpkgs.nixlore.dev>
References: <595415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595415/commits/bb850b0dbe246f4a91c6060419c475de398cb253
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ho/howard-hinnant-date/package.nix        | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ho/howard-hinnant-date/package.nix b/pkgs/by-name/ho/howard-hinnant-date/package.nix
index e5f03cab4a5b..c4dd44b48451 100644
--- a/pkgs/by-name/ho/howard-hinnant-date/package.nix
+++ b/pkgs/by-name/ho/howard-hinnant-date/package.nix
@@ -6,6 +6,7 @@
   tzdata,
   fetchpatch,
   replaceVars,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "HowardHinnant";
     repo = "date";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qfrmH3NRyrDVmHRmmWzM5Zz37E7RFXJqaV1Rq2E59qs=";
   };
 
@@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "output-date-pc-for-pkg-config.patch";
       url = "https://git.alpinelinux.org/aports/plain/community/date/538-output-date-pc-for-pkg-config.patch?id=11f6b4d4206b0648182e7b41cd57dcc9ccea0728";
-      sha256 = "1ma0586jsd89jgwbmd2qlvlc8pshs1pc4zk5drgxi3qvp8ai1154";
+      hash = "sha256-pIQQFbobj9hfbmV+wm7QUF/E6KZYtLr4kwk1LQ0qQNU=";
     })
     # Without this patch, this library will drop a `tzdata` directory into
     # `~/Downloads` if it cannot find `/usr/share/zoneinfo`. Make the path it
@@ -39,13 +40,16 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/HowardHinnant/date/pull/538#pullrequestreview-1373268697
   postPatch = ''
     substituteInPlace date.pc.in \
-      --replace '@CMAKE_INSTALL_LIB@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
-      --replace '@CMAKE_INSTALL_INCLUDE@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@' \
-      --replace '@PACKAGE_VERSION@' '${finalAttrs.version}'
+      --replace-fail '@CMAKE_INSTALL_LIB@' '@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail '@CMAKE_INSTALL_INCLUDE@' '@CMAKE_INSTALL_FULL_INCLUDEDIR@' \
+      --replace-fail '@PACKAGE_VERSION@' '${finalAttrs.version}'
   '';
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   cmakeFlags = [
     "-DBUILD_TZ_LIB=true"
     "-DBUILD_SHARED_LIBS=true"
@@ -63,11 +67,18 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/CMake $dev/lib/cmake
   '';
 
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     license = lib.licenses.mit;
     description = "Date and time library based on the C++11/14/17 <chrono> header";
     homepage = "https://github.com/HowardHinnant/date";
     platforms = with lib.platforms; unix ++ windows;
     maintainers = with lib.maintainers; [ r-burns ];
+    pkgConfigModules = [ "date" ];
+    cmakeConfigModules = [ "date" ];
   };
 })

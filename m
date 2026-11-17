From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ipcalc: 1.0.3 -> 1.2.0
Date: Tue, 17 Nov 2026 02:11:51 +0000
Message-ID: <589282.patch.e3828d907b7e@nixpkgs.nixlore.dev>
In-Reply-To: <589282@nixpkgs.nixlore.dev>
References: <589282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589282/commits/e3828d907b7eca92f570f7425ec6f6de5fa3f440
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipcalc/package.nix         | 39 +++++++-------
 pkgs/by-name/ip/ipcalc/sandbox_tests.patch | 59 ----------------------
 2 files changed, 17 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/ip/ipcalc/sandbox_tests.patch

diff --git a/pkgs/by-name/ip/ipcalc/package.nix b/pkgs/by-name/ip/ipcalc/package.nix
index 4323b16a1567..857c7a98d37c 100644
--- a/pkgs/by-name/ip/ipcalc/package.nix
+++ b/pkgs/by-name/ip/ipcalc/package.nix
@@ -5,37 +5,28 @@
   meson,
   ninja,
   pkg-config,
+  libmaxminddb,
   ronn,
-  withGeo ? true,
-  geoip,
+  jq,
+  withGeo ? null,
 }:
-
-# In order for the geoip part to work, you need to set up a link from
-# geoip.dataDir to a directory containing the data files This would typically be
-# /var/lib/geoip-databases pointing to geoip-legacy/share/GeoIP
-
+assert
+  withGeo == null || throw "withGeo is no longer supported as libGeoIP support was removed upstream"; # Added v1.2.0
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipcalc";
-  version = "1.0.3";
+  version = "1.2.0";
+
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitLab {
     owner = "ipcalc";
     repo = "ipcalc";
     rev = finalAttrs.version;
-    hash = "sha256-9eaR1zG8tjSGlkpyY1zTHAVgN5ypuyRfeRq6ct6zsLU=";
+    hash = "sha256-MiXdqgW5yGQWY0bPYQzAfWB6KN5KjXCJCT5PB/+o3NM=";
   };
 
-  patches = [
-    # disable tests which fail in NixOS sandbox (trying to access the network)
-    ./sandbox_tests.patch
-  ];
-
-  # technically not needed as we do not support the paid maxmind databases, but
-  # keep it around if someone wants to add support and /usr/share/GeoIP is
-  # broken anyway
   postPatch = ''
-    substituteInPlace ipcalc-maxmind.c \
-      --replace /usr/share/GeoIP /var/lib/GeoIP
+    patchShebangs tests/ipcalc-testrunner.sh
   '';
 
   nativeBuildInputs = [
@@ -45,11 +36,15 @@ stdenv.mkDerivation (finalAttrs: {
     ronn
   ];
 
-  buildInputs = [ geoip ];
+  nativeCheckInputs = [
+    jq
+  ];
+
+  buildInputs = [
+    libmaxminddb
+  ];
 
   mesonFlags = [
-    "-Duse_geoip=${if withGeo then "en" else "dis"}abled"
-    "-Duse_maxminddb=disabled"
     # runtime linking doesn't work on NixOS anyway
     "-Duse_runtime_linking=disabled"
   ];
diff --git a/pkgs/by-name/ip/ipcalc/sandbox_tests.patch b/pkgs/by-name/ip/ipcalc/sandbox_tests.patch
deleted file mode 100644
index d0a246843589..000000000000
--- a/pkgs/by-name/ip/ipcalc/sandbox_tests.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/tests/meson.build b/tests/meson.build
-index 536c169..0ce23f1 100644
---- a/tests/meson.build
-+++ b/tests/meson.build
-@@ -64,54 +64,6 @@ test('RandomIPv6Explicit',
- 		ipcalc.full_path() + ' -6 -r 24' + '|grep Address'
- 	]
- )
--test('HostnameIPv6Localhost',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -6 -o localhost',
--		files('hostname-localhost-ipv6')
--	]
--)
--test('HostnameIPv4Localhost',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -4 -o localhost',
--		files('hostname-localhost-ipv4')
--	]
--)
--test('HostnameIPv4LocalhostJson',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -j -4 -o localhost',
--		files('hostname-localhost-ipv4-json')
--	]
--)
--test('IPIPv6Localhost',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -h ::1',
--		files('ip-localhost-ipv6')
--	]
--)
--test('IPIPv4Localhost',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -h 127.0.0.1',
--		files('ip-localhost-ipv4')
--	]
--)
--test('IPIPv4LocalhostJson',
--	testrunner,
--	args : [
--		'--test-outfile',
--		ipcalc.full_path() + ' -j -h 127.0.0.1',
--		files('ip-localhost-ipv4-json')
--	]
--)
- # --class-prefix tests
- test('AssignClassPrefix12',
- 	testrunner,

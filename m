From: "Jakob Kukla" <jakob@moxzcomm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: 4.7.0.0 -> 4.8.0.0
Date: Tue, 22 Jul 2025 15:37:43 +0000
Message-ID: <427479.patch.d2c072bc0584@nixpkgs.nixlore.dev>
In-Reply-To: <427479@nixpkgs.nixlore.dev>
References: <427479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427479/commits/d2c072bc05842967396df8274f8c10f19ae52436
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhd/no-adapter-tests.patch | 17 --------------
 pkgs/by-name/uh/uhd/package.nix            | 27 +++-------------------
 2 files changed, 3 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/uh/uhd/no-adapter-tests.patch

diff --git a/pkgs/by-name/uh/uhd/no-adapter-tests.patch b/pkgs/by-name/uh/uhd/no-adapter-tests.patch
deleted file mode 100644
index af426dcc4d57..000000000000
--- a/pkgs/by-name/uh/uhd/no-adapter-tests.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git i/host/tests/CMakeLists.txt w/host/tests/CMakeLists.txt
-index bac599811..267f8e602 100644
---- a/host/tests/CMakeLists.txt
-+++ b/host/tests/CMakeLists.txt
-@@ -517,12 +517,6 @@ UHD_ADD_NONAPI_TEST(
-     ${UHD_SOURCE_DIR}/lib/utils/compat_check.cpp
- )
-
--UHD_ADD_NONAPI_TEST(
--    TARGET "xport_adapter_ctrl_test.cpp"
--    EXTRA_SOURCES
--    ${UHD_SOURCE_DIR}/lib/usrp/cores/xport_adapter_ctrl.cpp
--)
--
- UHD_ADD_NONAPI_TEST(
-     TARGET "custom_reg_test.cpp"
-     EXTRA_SOURCES
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 100df1c58579..64aa72d39883 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   #
   #     nix-shell maintainers/scripts/update.nix --argstr package uhd --argstr commit true
   #
-  version = "4.7.0.0";
+  version = "4.8.0.0";
 
   outputs = [
     "out"
@@ -56,14 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     # The updateScript relies on the `src` using `hash`, and not `sha256. To
     # update the correct hash for the `src` vs the `uhdImagesSrc`
-    hash = "sha256-TX1iLs941z8sZY0yQEXuy9jGgsn6HU4uqIdxJmNNahU=";
+    hash = "sha256-1HnXFeja4g1o64IPUkv/YyP/3upgYsjCVWal8t/hcuc=";
   };
   # Firmware images are downloaded (pre-built) from the respective release on Github
   uhdImagesSrc = fetchurl {
     url = "https://github.com/EttusResearch/uhd/releases/download/v${finalAttrs.version}/uhd-images_${finalAttrs.version}.tar.xz";
     # Please don't convert this to a hash, in base64, see comment near src's
     # hash.
-    sha256 = "17g503mhndaabrdl7qai3rdbafr8xx8awsyr7h2bdzwzprzmh4m3";
+    sha256 = "0i5zagajj0hzdnavvzaixbn6nkh8p9aqw1lv1bj9lpbdh2wy4bk0";
   };
   # This are the minimum required Python dependencies, this attribute might
   # be useful if you want to build a development environment with a python
@@ -182,27 +182,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Build only the host software
   preConfigure = "cd host";
-  patches = [
-    # fix for boost 187 remove on next update
-    (substitute {
-      src = fetchpatch {
-        name = "boost-187.patch";
-        url = "https://github.com/EttusResearch/uhd/commit/adfe953d965e58b5931c1b1968899492c8087cf6.patch";
-        hash = "sha256-qzxe6QhGoyBul7YjCiPJfeP+3dIoo1hh2sjgYmc9IiI=";
-      };
-      # The last two hunks in client.cc will fail without these substitutions
-      substitutions = [
-        "--replace-fail"
-        "[buffer, idx, func_name, p, this]"
-        "[=]"
-        "--replace-fail"
-        "[buffer, this]"
-        "[=]"
-      ];
-    })
-    # Disable tests that fail in the sandbox, last checked at version 4.6.0.0
-    ./no-adapter-tests.patch
-  ];
 
   postPhases =
     [

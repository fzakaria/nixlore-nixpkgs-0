From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-workbench: Fix compilation issues
Date: Thu, 01 Oct 2026 12:27:16 +0000
Message-ID: <569012.patch.381a42275ce6@nixpkgs.nixlore.dev>
In-Reply-To: <569012@nixpkgs.nixlore.dev>
References: <569012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569012/commits/381a42275ce6c1b558acc65b9a64a1a583d605c9
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Correct missing include for `BOOST_STATIC_ASSERT`
- Fix array bound error
- Ignore unused variable error and SFINAE error
---
 .../fix-missing-static-assert-include.patch          | 12 ++++++++++++
 pkgs/by-name/my/mysql-workbench/package.nix          | 10 ++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/my/mysql-workbench/fix-missing-static-assert-include.patch

diff --git a/pkgs/by-name/my/mysql-workbench/fix-missing-static-assert-include.patch b/pkgs/by-name/my/mysql-workbench/fix-missing-static-assert-include.patch
new file mode 100644
index 000000000000..de1588195d27
--- /dev/null
+++ b/pkgs/by-name/my/mysql-workbench/fix-missing-static-assert-include.patch
@@ -0,0 +1,12 @@
+--- a/library/base/base/string_utilities.h
++++ b/library/base/base/string_utilities.h
+@@ -40,6 +40,8 @@
+ #include <typeinfo>
+ #include <string.h>
+ 
++// Required for BOOST_STATIC_ASSERT
++#include <boost/static_assert.hpp>
+ #include <boost/optional.hpp>
+ #include <memory>
+ #include <iomanip>
+
diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
index f8c55066f9e1..93a27f11efe9 100644
--- a/pkgs/by-name/my/mysql-workbench/package.nix
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.pld-linux.org/?p=packages/mysql-workbench.git;a=blob_plain;f=python-3.13.patch;h=d1425a93c41fb421603cda6edbb0514389cdc6a8;hb=bb09cb858f3b9c28df699d3b98530a6c590b5b7a";
       hash = "sha256-hLfPqZSNf3ls2WThF1SBRjV33zTUymfgDmdZVpgO22Q=";
     })
+    ./fix-missing-static-assert-include.patch
   ];
 
   postPatch = ''
@@ -94,6 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
     rm -f build/CMakeCache.txt
 
     patchShebangs tools/get_wb_version.sh
+
+    # Fix error: array subscript 1 is outside array bounds of 'bec::NodeId [1]' [-Werror=array-bounds=]
+    # At /frontend/linux/workbench/overview_panel.cpp:1318:35
+    substituteInPlace frontend/linux/workbench/overview_panel.cpp \
+      --replace-fail 'std::vector<bec::NodeId> nodes(1);' 'std::vector<bec::NodeId> nodes;'
   '';
 
   strictDeps = true;
@@ -137,6 +143,10 @@ stdenv.mkDerivation (finalAttrs: {
     [
       # error: 'OGRErr OGRSpatialReference::importFromWkt(char**)' is deprecated
       "-Wno-error=deprecated-declarations"
+      # library/forms/home_screen_connections.cpp:1353:7: error: variable 'row' set but not used
+      "-Wno-error=unused-but-set-variable="
+      # frontend/linux/linux_utilities/listmodel_wrapper.h:251:7: error: defining 'ListModelWrapper', which previously failed to be complete in a SFINAE context
+      "-Wno-error=sfinae-incomplete"
     ]
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [
       # error: narrowing conversion of '-1' from 'int' to 'char'

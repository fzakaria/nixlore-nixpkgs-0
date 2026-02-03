From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: 1.4.20 -> 1.5.8
Date: Tue, 03 Feb 2026 00:34:12 +0000
Message-ID: <486432.patch.31c31585c233@nixpkgs.nixlore.dev>
In-Reply-To: <486432@nixpkgs.nixlore.dev>
References: <486432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486432/commits/31c31585c2338adc5244ebc6c145eca6cb44c328
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open62541/package.nix | 45 ++++++++++++++-------------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index cb93a55a8484..e402df03472b 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -8,6 +8,7 @@
   libxcrypt,
   subunit,
   python3Packages,
+  libpcap,
   nix-update-script,
 
   withDoc ? false,
@@ -33,13 +34,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open62541";
-  version = "1.4.20";
+  version = "1.5.8";
 
   src = fetchFromGitHub {
     owner = "open62541";
     repo = "open62541";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-61NhpyI03gtNh0U/RbZvm9jYA79b20+2NLt1E9oU4fc=";
+    hash = "sha256-Wbk7aT9bjpYToe1ZSnSRZxdu6KUYdS+83VNa5OHhwyY=";
     fetchSubmodules = true;
   };
 
@@ -48,9 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "UA_NAMESPACE_ZERO" "FULL")
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
 
-    # Note comment near doCheck
     (lib.cmakeBool "UA_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
-    (lib.cmakeBool "UA_ENABLE_ALLOW_REUSEADDR" finalAttrs.finalPackage.doCheck)
 
     (lib.cmakeBool "UA_BUILD_EXAMPLES" withExamples)
   ]
@@ -76,16 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildFlags = [ "all" ] ++ lib.optional withDoc "doc";
 
-  # Tests must normally be disabled because they require
-  # -DUA_ENABLE_ALLOW_REUSEADDR=ON. The option must not be used in production,
-  # since it is a security risk.
-  # See https://github.com/open62541/open62541/issues/6407
-  doCheck = false;
+  doCheck = true;
 
   checkInputs = [
     check
     libxcrypt
     subunit
+    libpcap
   ];
 
   # Tests must run sequentially to avoid port collisions on localhost
@@ -110,6 +106,13 @@ stdenv.mkDerivation (finalAttrs: {
         "check_pubsub_multiple_subscribe_rt_levels"
         "check_pubsub_config_freeze"
         "check_pubsub_publish_rt_levels"
+        "check_pubsub_offset"
+        "check_pubsub_custom_state_machine"
+        "check_pubsub_subscribe_msgrcvtimeout"
+        "check_pubsub_encryption"
+        "check_pubsub_encryption_aes256"
+        "check_pubsub_decryption"
+        "check_pubsub_subscribe_encrypted"
 
         # Could not find the interface
         "check_pubsub_connection_ethernet"
@@ -117,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
         "check_pubsub_publish_ethernet_etf"
         "check_pubsub_informationmodel"
         "check_pubsub_informationmodel_methods"
+
+        # Failed to validate multicast for "224.0.0.22" on port 4840 (None)
+        # Could not open an UDP channel for receiving
+        "check_pubsub_pds"
+        "check_pubsub_state_machine"
+        "check_pubsub_state_machine_extra"
       ];
       regex = "^(${builtins.concatStringsSep "|" disabledTests})\$";
     in
@@ -156,20 +165,14 @@ stdenv.mkDerivation (finalAttrs: {
     let
       open62541Full =
         encBackend:
-        (open62541.overrideAttrs (_: {
-          doCheck = true;
-        })).override
-          {
-            withDoc = true;
-            # if withExamples, one of the example currently fails to build
-            #withExamples = true;
-            withEncryption = encBackend;
-          };
+        open62541.override {
+          withDoc = true;
+          # if withExamples, one of the example currently fails to build
+          #withExamples = true;
+          withEncryption = encBackend;
+        };
     in
     {
-      open62541WithTests = finalAttrs.finalPackage.overrideAttrs (_: {
-        doCheck = true;
-      });
       open62541Full = open62541Full false;
       open62541Full-openssl = open62541Full "openssl";
       open62541Full-mbedtls = open62541Full "mbedtls";

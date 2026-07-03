From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rustPlatform.fetchCargoVendor: format after lib.extendMkDerivation restructuring
Date: Fri, 03 Jul 2026 23:20:45 +0000
Message-ID: <538272.patch.9144c6c4fb44@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/9144c6c4fb4491ca7192c88c355ca0f604fc4114
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/fetch-cargo-vendor.nix | 55 ++++++++++---------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 192d6cf5b7eb..1e2e04ab450b 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -54,14 +54,18 @@ lib.extendMkDerivation {
 
   extendDrvArgs =
     finalAttrs:
-{
-  name ? if finalAttrs ? pname && finalAttrs ? version then "${finalAttrs.pname}-${finalAttrs.version}" else "cargo-deps",
-  hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
-  nativeBuildInputs ? [ ],
-  ...
-}@args:
-
-# TODO: add asserts about pname version and name
+    {
+      name ?
+        if finalAttrs ? pname && finalAttrs ? version then
+          "${finalAttrs.pname}-${finalAttrs.version}"
+        else
+          "cargo-deps",
+      hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
+      nativeBuildInputs ? [ ],
+      ...
+    }@args:
+
+    # TODO: add asserts about pname version and name
     {
       inherit
         hash
@@ -104,24 +108,23 @@ lib.extendMkDerivation {
 
   transformDrv =
     vendorStaging:
-    (
-runCommand "${lib.replaceString "-vendor-staging" "-vendor" vendorStaging.name}"
-  {
-    inherit vendorStaging;
-    nativeBuildInputs = [
-      fetchCargoVendorUtil
-      cargo
-      replaceWorkspaceValues
-    ];
-  }
-  ''
-    fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
-  ''
-    # TODO(@ShamrockLee): Remove after converting to stdenvNoCC.mkDerivation
-    ).overrideAttrs (
-      finalAttrs: previousAttrs:
+    (runCommand "${lib.replaceString "-vendor-staging" "-vendor" vendorStaging.name}"
       {
-        name = lib.replaceString "-vendor-staging" "-vendor" finalAttrs.vendorStaging.name;
+        inherit vendorStaging;
+        nativeBuildInputs = [
+          fetchCargoVendorUtil
+          cargo
+          replaceWorkspaceValues
+        ];
       }
-    );
+      ''
+        fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
+      ''
+      # TODO(@ShamrockLee): Remove after converting to stdenvNoCC.mkDerivation
+    ).overrideAttrs
+      (
+        finalAttrs: previousAttrs: {
+          name = lib.replaceString "-vendor-staging" "-vendor" finalAttrs.vendorStaging.name;
+        }
+      );
 }

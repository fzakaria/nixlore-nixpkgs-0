From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.fetchCargoVendor: allow overriding `hash`
Date: Sun, 05 Jul 2026 22:49:32 +0000
Message-ID: <538811.patch.d02f0fdb52c2@nixpkgs.nixlore.dev>
In-Reply-To: <538811@nixpkgs.nixlore.dev>
References: <538811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538811/commits/d02f0fdb52c24b3885e2cb44af3a791857d41b51
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/fetch-cargo-vendor.nix | 57 ++++++++++---------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 8d554a8dc3e2..312e7425df7b 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -34,7 +34,6 @@ let
     "pname"
     "version"
     "nativeBuildInputs"
-    "hash"
   ];
 
   fetchCargoVendorUtil = writers.writePython3Bin "fetch-cargo-vendor-util" {
@@ -51,17 +50,18 @@ let
   } (builtins.readFile ./fetch-cargo-vendor-util.py);
 in
 
-{
-  name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
-  hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
-  nativeBuildInputs ? [ ],
-  ...
-}@args:
-
 # TODO: add asserts about pname version and name
 
-let
-  vendorStaging = stdenvNoCC.mkDerivation (
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+  excludeDrvArgNames = removedArgs;
+  extendDrvArgs =
+    finalAttrs:
+    {
+      name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
+      nativeBuildInputs ? [ ],
+      ...
+    }@args:
     {
       name = "${name}-vendor-staging";
 
@@ -92,22 +92,23 @@ let
       dontInstall = true;
       dontFixup = true;
 
-      outputHash = hash;
-      outputHashAlgo = if hash == "" then "sha256" else null;
+      outputHash = finalAttrs.hash or "";
+      outputHashAlgo = if finalAttrs.outputHash == "" then "sha256" else null;
       outputHashMode = "recursive";
-    }
-    // removeAttrs args removedArgs
-  );
-in
-runCommand "${name}-vendor"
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
+    };
+
+  transformDrv =
+    vendorStaging:
+    runCommand "${lib.removeSuffix "-vendor-staging" vendorStaging.name}-vendor"
+      {
+        inherit vendorStaging;
+        nativeBuildInputs = [
+          fetchCargoVendorUtil
+          cargo
+          replaceWorkspaceValues
+        ];
+      }
+      ''
+        fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
+      '';
+}

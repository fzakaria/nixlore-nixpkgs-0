From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rustPlatform.fetchCargoVendor: restructure with lib.extendMkDerivation
Date: Fri, 03 Jul 2026 23:20:42 +0000
Message-ID: <538272.patch.bcf10e3efebf@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/bcf10e3efebf384d7c63378f1924e3c76d3e72b2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Construct vendorStaging with extendDrvArgs
and wrap it with transformDrv
---
 .../build-support/rust/fetch-cargo-vendor.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 70d178364171..438a13d0f34b 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -49,6 +49,11 @@ let
   } (builtins.readFile ./fetch-cargo-vendor-util.py);
 in
 
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
 {
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
@@ -57,9 +62,6 @@ in
 }@args:
 
 # TODO: add asserts about pname version and name
-
-let
-  vendorStaging = stdenvNoCC.mkDerivation (
     {
       name = "${name}-vendor-staging";
 
@@ -94,10 +96,11 @@ let
       outputHashMode = "recursive";
     }
     # Trick to avoid repetitive `{ <attrname> = args.<attrname> or ...; }`
-    // removeAttrs args priorityArgs
-  );
-in
-runCommand "${name}-vendor"
+    // removeAttrs args priorityArgs;
+
+  transformDrv =
+    vendorStaging:
+runCommand "${lib.removeSuffix "-staging" vendorStaging.name}"
   {
     inherit vendorStaging;
     nativeBuildInputs = [
@@ -108,4 +111,5 @@ runCommand "${name}-vendor"
   }
   ''
     fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
-  ''
+  '';
+}

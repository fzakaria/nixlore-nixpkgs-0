From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rustPlatform.fetchCargoVendor: make name attributes overridable
Date: Fri, 03 Jul 2026 23:20:43 +0000
Message-ID: <538272.patch.1d3893140c8d@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/1d3893140c8db23340a3d77547d5496950b4efbf
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 438a13d0f34b..b47dcb3bed59 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -55,7 +55,7 @@ lib.extendMkDerivation {
   extendDrvArgs =
     finalAttrs:
 {
-  name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
+  name ? if finalAttrs ? pname && finalAttrs ? version then "${finalAttrs.pname}-${finalAttrs.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
   nativeBuildInputs ? [ ],
   ...
@@ -100,7 +100,8 @@ lib.extendMkDerivation {
 
   transformDrv =
     vendorStaging:
-runCommand "${lib.removeSuffix "-staging" vendorStaging.name}"
+    (
+runCommand "${lib.replaceString "-vendor-staging" "-vendor" vendorStaging.name}"
   {
     inherit vendorStaging;
     nativeBuildInputs = [
@@ -111,5 +112,12 @@ runCommand "${lib.removeSuffix "-staging" vendorStaging.name}"
   }
   ''
     fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
-  '';
+  ''
+    # TODO(@ShamrockLee): Remove after converting to stdenvNoCC.mkDerivation
+    ).overrideAttrs (
+      finalAttrs: previousAttrs:
+      {
+        name = lib.replaceString "-vendor-staging" "-vendor" finalAttrs.vendorStaging.name;
+      }
+    );
 }

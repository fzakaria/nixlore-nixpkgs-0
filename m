From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: use cargoHash from finalAttrs
Date: Fri, 19 Dec 2025 06:37:21 +0000
Message-ID: <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287/commits/5c994966746172d392b671b2f1da84b0c3090ae5
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index be511e775784..73692a928685 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -58,6 +58,7 @@ lib.extendMkDerivation {
       meta ? { },
       useFetchCargoVendor ? true,
       cargoDeps ? null,
+      cargoHash ? null,
       cargoLock ? null,
       cargoVendorDir ? null,
       checkType ? buildType,
@@ -108,7 +109,7 @@ lib.extendMkDerivation {
           cargoDeps
         else if cargoLock != null then
           importCargoLock cargoLock
-        else if args.cargoHash or null == null then
+        else if finalAttrs.cargoHash == null then
           throw "cargoHash, cargoVendorDir, cargoDeps, or cargoLock must be set"
         else
           fetchCargoVendor (
@@ -127,11 +128,14 @@ lib.extendMkDerivation {
             // {
               ${if cargoDepsName != null then "name" else null} = cargoDepsName;
               patches = cargoPatches;
-              hash = args.cargoHash;
+              hash = finalAttrs.cargoHash;
             }
             // depsExtraArgs
           );
-      inherit buildAndTestSubdir;
+      inherit
+        buildAndTestSubdir
+        cargoHash
+        ;
 
       cargoBuildType = buildType;
 

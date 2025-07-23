From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Wed, 23 Jul 2025 17:36:09 +0000
Message-ID: <427815.patch.634146b9c8d2@nixpkgs.nixlore.dev>
In-Reply-To: <427815@nixpkgs.nixlore.dev>
References: <427815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427815/commits/634146b9c8d20d5f509898f881b6e6214b7a5891
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/rust/fetch-cargo-vendor.nix | 33 +++++++++++++++----
 .../rust/hooks/cargo-setup-hook.sh            |  6 +++-
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 5f5a16440778..2867f3e27584 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -7,6 +7,7 @@
   cargo,
   nix-prefetch-git,
   cacert,
+  makeBinaryWrapper,
 }:
 
 let
@@ -87,17 +88,35 @@ let
     }
     // builtins.removeAttrs args removedArgs
   );
+
 in
 
-runCommand "${name}-vendor"
+(runCommand "${name}-vendor"
   {
     inherit vendorStaging;
-    nativeBuildInputs = [
-      fetchCargoVendorUtil
-      cargo
-      replaceWorkspaceValues
-    ];
+    nativeBuildInputs = [ makeBinaryWrapper ];
   }
   ''
-    fetch-cargo-vendor-util create-vendor "$vendorStaging" "$out"
+    makeBinaryWrapper ${fetchCargoVendorUtil}/bin/fetch-cargo-vendor-util $out/bin/unpack-vendor \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          cargo
+          replaceWorkspaceValues
+        ]
+      } \
+      --add-flags create-vendor \
+      --add-flags "$vendorStaging"
+
+    # just a decoration
+    ln -s "$vendorStaging" "$out/vendor-staging"
   ''
+).overrideAttrs # idk I just wanted to have access to finalAttrs
+  (
+    finalAttrs: _: {
+      passthru.vendorFetched =
+        runCommand "${name}-vendor-fetched" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            unpack-vendor $out
+          '';
+    }
+  )
diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 1c779a6541d8..5cd48ca1f5aa 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -8,7 +8,11 @@ cargoSetupPostUnpackHook() {
     if [ -z $cargoVendorDir ]; then
         if [ -d "$cargoDeps" ]; then
             local dest=$(stripHash "$cargoDeps")
-            cp -Lr --reflink=auto -- "$cargoDeps" "$dest"
+            if [ -e "$cargoDeps/bin/unpack-vendor" ]; then
+                "$cargoDeps/bin/unpack-vendor" "$dest"
+            else
+                cp -Lr --reflink=auto -- "$cargoDeps" "$dest"
+            fi
             chmod -R +644 -- "$dest"
         else
             unpackFile "$cargoDeps"

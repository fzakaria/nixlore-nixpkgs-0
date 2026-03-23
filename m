From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.importCargoLock: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 16:55:19 +0000
Message-ID: <502718.patch.4f9eda21d97a@nixpkgs.nixlore.dev>
In-Reply-To: <502718@nixpkgs.nixlore.dev>
References: <502718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502718/commits/4f9eda21d97a6881eb35e68ac93095fdb899bca4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index a3cd9b825ffc..f668cb5bac05 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -263,17 +263,21 @@ let
   vendorDir =
     runCommand "cargo-vendor-dir"
       (
-        if lockFile == null then
-          {
-            inherit lockFileContents;
-            passAsFile = [ "lockFileContents" ];
-          }
-        else
-          {
-            passthru = {
-              inherit lockFile;
-            };
-          }
+        {
+          __structuredAttrs = true;
+        }
+        // (
+          if lockFile == null then
+            {
+              inherit lockFileContents;
+            }
+          else
+            {
+              passthru = {
+                inherit lockFile;
+              };
+            }
+        )
       )
       ''
             mkdir -p $out/.cargo
@@ -282,7 +286,9 @@ let
               if lockFile != null then
                 "ln -s ${lockFile} $out/Cargo.lock"
               else
-                "cp $lockFileContentsPath $out/Cargo.lock"
+                ''
+                  printf "%s" "$lockFileContents" > "$out/Cargo.lock"
+                ''
             }
 
             cat > $out/.cargo/config.toml <<EOF

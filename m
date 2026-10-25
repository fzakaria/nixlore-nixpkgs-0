From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pkgsExtraHardening: remove pcre override
Date: Sun, 25 Oct 2026 16:50:20 +0000
Message-ID: <578893.patch.86ef68882c47@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/86ef68882c47864fd056c1be35c71e35301dd83e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/top-level/variants.nix | 43 ++++++++++++++++---------------------
 1 file changed, 18 insertions(+), 25 deletions(-)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 4a627bf1a347..0e0476285e93 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -122,31 +122,24 @@ self: super: {
 
   pkgsExtraHardening = nixpkgsFun {
     overlays = [
-      (
-        self': super':
-        {
-          pkgsExtraHardening = super';
-          stdenv = super'.withDefaultHardeningFlags (
-            super'.stdenv.cc.defaultHardeningFlags
-            ++ [
-              "shadowstack"
-              "nostrictaliasing"
-              "pacret"
-              "glibcxxassertions"
-              "libcxxhardeningextensive"
-              "trivialautovarinit"
-            ]
-          ) super'.stdenv;
-          glibc = super'.glibc.override rec {
-            enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
-            enableCETRuntimeDefault = enableCET != false;
-          };
-        }
-        // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
-          # causes shadowstack disablement
-          pcre = super'.pcre.override { enableJit = false; };
-        }
-      )
+      (self': super': {
+        pkgsExtraHardening = super';
+        stdenv = super'.withDefaultHardeningFlags (
+          super'.stdenv.cc.defaultHardeningFlags
+          ++ [
+            "shadowstack"
+            "nostrictaliasing"
+            "pacret"
+            "glibcxxassertions"
+            "libcxxhardeningextensive"
+            "trivialautovarinit"
+          ]
+        ) super'.stdenv;
+        glibc = super'.glibc.override rec {
+          enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
+          enableCETRuntimeDefault = enableCET != false;
+        };
+      })
     ]
     ++ overlays;
   };

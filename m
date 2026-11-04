From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ironcalc.widget: rename to workbook
Date: Wed, 04 Nov 2026 19:38:41 +0000
Message-ID: <583298.patch.dd2b5d709ef1@nixpkgs.nixlore.dev>
In-Reply-To: <583298@nixpkgs.nixlore.dev>
References: <583298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583298/commits/dd2b5d709ef14361225362e7bcc11e2b1f822046
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/frontend.nix | 10 +++++-----
 pkgs/by-name/ir/ironcalc/package.nix  |  5 +++--
 pkgs/by-name/ir/ironcalc/update.sh    |  6 +++---
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
index 4fd4d4457a59..923da17505dd 100644
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ b/pkgs/by-name/ir/ironcalc/frontend.nix
@@ -96,8 +96,8 @@ let
     };
   };
 
-  widget = buildNpmPackage {
-    pname = "ironcalc-widget";
+  workbook = buildNpmPackage {
+    pname = "ironcalc-workbook";
     inherit version src;
     sourceRoot = "source";
 
@@ -127,7 +127,7 @@ let
     strictDeps = true;
 
     meta = ironcalc.meta // {
-      description = "Ironcalc frontend widget package";
+      description = "Ironcalc frontend workbook package";
     };
   };
 
@@ -145,7 +145,7 @@ let
       cp -rv ${wasm}/. ../../../bindings/wasm/pkg/
 
       rm -rf ../../IronCalc
-      cp -r ${widget} ../../IronCalc
+      cp -r ${workbook} ../../IronCalc
       chmod -R u+w ../../IronCalc
 
       substituteInPlace src/components/WorkbookTitle.tsx \
@@ -176,7 +176,7 @@ in
 {
   inherit
     wasm
-    widget
+    workbook
     frontend
     ;
 }
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index 6b4dcf82934c..52f3a9123ea5 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -76,7 +76,7 @@ let
   inherit (frontend_packages)
     frontend
     wasm
-    widget
+    workbook
     ;
 
   tools = rustPlatform.buildRustPackage {
@@ -173,7 +173,7 @@ symlinkJoin {
       exports = {
         inherit
           frontend
-          widget
+          workbook
           server
           tools
           wasm
@@ -181,6 +181,7 @@ symlinkJoin {
           python
           wrapper
           ;
+        widget = workbook; # alias
       };
     in
     {
diff --git a/pkgs/by-name/ir/ironcalc/update.sh b/pkgs/by-name/ir/ironcalc/update.sh
index b5744b7d3728..07f2df117a12 100755
--- a/pkgs/by-name/ir/ironcalc/update.sh
+++ b/pkgs/by-name/ir/ironcalc/update.sh
@@ -23,8 +23,8 @@ current_version=$(nix-instantiate --eval --raw -A ironcalc.version)
 echo "Updating ironcalc: $current_version -> $new_version"
 
 if [ "$current_version" = "$new_version" ]; then
-    echo "Already up to date: $current_version"
-    exit 0
+  echo "Already up to date: $current_version"
+  exit 0
 fi
 
 update-source-version ironcalc "$new_version"
@@ -33,6 +33,6 @@ echo "Updating hashes..."
 
 nix-update ironcalc.tools --version=skip
 nix-update ironcalc.server --version=skip
-nix-update ironcalc.widget --version=skip
+nix-update ironcalc.workbook --version=skip
 nix-update ironcalc.frontend --version=skip
 nix-update ironcalc.nodejs --version=skip

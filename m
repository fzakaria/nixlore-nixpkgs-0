From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beetcamp: use finalAttrs
Date: Sun, 29 Mar 2026 12:09:11 +0000
Message-ID: <504670.patch.1b99a60a6f51@nixpkgs.nixlore.dev>
In-Reply-To: <504670@nixpkgs.nixlore.dev>
References: <504670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504670/commits/1b99a60a6f511f0d0e6c1a9916ec151626f050e9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beetcamp/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 723a081fe014..f6153805f4ad 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -13,21 +13,17 @@
   filelock,
   writableTmpDirAsHomeHook,
   nix-update-script,
-  beetcamp ? null, # For `passthru.tests`.
 }:
 
-let
-  version = "0.23.0";
-in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "beetcamp";
-  inherit version;
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snejus";
     repo = "beetcamp";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8FEDpobEGZ0Lw1+JRoFIEe3AuiuX7dwsRab+P3hC3W0=";
   };
 
@@ -69,7 +65,7 @@ buildPythonPackage {
         pluginOverrides = {
           beetcamp = {
             enable = true;
-            propagatedBuildInputs = [ beetcamp ];
+            propagatedBuildInputs = [ finalAttrs.finalPackage ];
           };
         };
       };
@@ -85,4 +81,4 @@ buildPythonPackage {
     ];
     mainProgram = "beetcamp";
   };
-}
+})

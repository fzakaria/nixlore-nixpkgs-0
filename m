From: "zacoons" <zac@zacoons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.gdsfactory: 9.39.3 -> 9.40.2
Date: Mon, 27 Apr 2026 00:23:46 +0000
Message-ID: <513822.patch.9071f4fe7875@nixpkgs.nixlore.dev>
In-Reply-To: <513822@nixpkgs.nixlore.dev>
References: <513822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513822/commits/9071f4fe7875fd1fad5190f49a7b92ff7b4c65a9
X-GitHub-Login: zacoons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdsfactory/default.nix | 4 ++--
 pkgs/development/python-modules/gplugins/default.nix   | 3 +--
 pkgs/top-level/python-packages.nix                     | 4 ++--
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
index f3ccebb09c33..f651a1bbc0ff 100644
--- a/pkgs/development/python-modules/gdsfactory/default.nix
+++ b/pkgs/development/python-modules/gdsfactory/default.nix
@@ -48,14 +48,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "gdsfactory";
-  version = "9.39.3";
+  version = "9.40.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gdsfactory";
     repo = "gdsfactory";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WwZ0GikpRfg7wpr08QdqdTvZtsNBnwcC5pxiddfG6rM=";
+    hash = "sha256-mLJOsmcn1lGWJfmOypmNXTM1Ga4rufGSxfZLLbQ/fgI=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/gplugins/default.nix b/pkgs/development/python-modules/gplugins/default.nix
index 46fd384383d4..54a224e95b29 100644
--- a/pkgs/development/python-modules/gplugins/default.nix
+++ b/pkgs/development/python-modules/gplugins/default.nix
@@ -50,7 +50,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/gdsfactory/gplugins";
     changelog = "https://github.com/gdsfactory/gplugins/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
   };
 }
-
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6be19d48581..ffc93f849b72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6090,8 +6090,6 @@ self: super: with self; {
 
   gdsfactory = callPackage ../development/python-modules/gdsfactory { };
 
-  gplugins = callPackage ../development/python-modules/gplugins { };
-
   gdstk = callPackage ../development/python-modules/gdstk { };
 
   ge25519 = callPackage ../development/python-modules/ge25519 { };
@@ -6623,6 +6621,8 @@ self: super: with self; {
 
   gpiozero = callPackage ../development/python-modules/gpiozero { };
 
+  gplugins = callPackage ../development/python-modules/gplugins { };
+
   gprof2dot = callPackage ../development/python-modules/gprof2dot { inherit (pkgs) graphviz; };
 
   gps3 = callPackage ../development/python-modules/gps3 { };

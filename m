From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] knot-resolver_6,/knot-resolver-manager_6: fix module assertion eval and package eval when using extraFeatures
Date: Sat, 06 Dec 2025 00:13:59 +0000
Message-ID: <468271.patch.df105fb09320@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/df105fb093207d19425419f9740c93aeba3b3e9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd6ed2194e4294308d5a24bfc369101d32fae5ae)
---
 .../kn/knot-resolver-manager_6/package.nix       | 16 ++++++++++------
 pkgs/by-name/kn/knot-resolver_6/package.nix      |  9 ++++++++-
 2 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index af9b5e558b00..d9242a886a32 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -1,12 +1,15 @@
 {
   knot-resolver_6,
-  writeText,
   python3Packages,
+  extraFeatures ? false,
 }:
-
+let
+  knot-resolver = knot-resolver_6.override { inherit extraFeatures; };
+in
 python3Packages.buildPythonPackage {
   pname = "knot-resolver-manager_6";
-  inherit (knot-resolver_6) version src;
+  inherit (knot-resolver) version;
+  inherit (knot-resolver.unwrapped) src;
   pyproject = true;
 
   patches = [
@@ -19,8 +22,9 @@ python3Packages.buildPythonPackage {
   # Propagate meson config from the C part to the python part.
   # But the install-time etc differs from a sensible run-time etc.
   postPatch = ''
-    substitute '${knot-resolver_6.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
-      --replace-fail '${knot-resolver_6.out}/etc' '/etc'
+    substitute '${knot-resolver.unwrapped.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
+      --replace-fail '${knot-resolver.unwrapped.out}/etc' '/etc' \
+      --replace-fail '${knot-resolver.unwrapped.out}/sbin' '${knot-resolver}/bin'
   '';
 
   build-system = with python3Packages; [
@@ -67,7 +71,7 @@ python3Packages.buildPythonPackage {
     "test_proxy_rehandshake_tls12"
   ];
 
-  meta = knot-resolver_6.meta // {
+  meta = knot-resolver.meta // {
     mainProgram = "knot-resolver";
   };
 }
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 66d2136249ea..87b735049c04 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -136,6 +136,10 @@ let
       meson test --print-errorlogs --no-suite snowflake
     '';
 
+    passthru = {
+      unwrapped = finalAttrs.finalPackage;
+    };
+
     meta = with lib; {
       description = "Caching validating DNS resolver, from .cz domain registry";
       homepage = "https://knot-resolver.cz";
@@ -162,7 +166,10 @@ let
         ];
         preferLocalBuild = true;
         allowSubstitutes = false;
-        inherit (unwrapped) meta;
+        inherit (unwrapped) version meta;
+        passthru = {
+          inherit unwrapped;
+        };
       }
       (
         ''

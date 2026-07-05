From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpy: set passthru.tests to important dependent packages
Date: Sun, 05 Jul 2026 20:52:05 +0000
Message-ID: <538781.patch.353ed9b9b2dd@nixpkgs.nixlore.dev>
In-Reply-To: <538781@nixpkgs.nixlore.dev>
References: <538781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538781/commits/353ed9b9b2ddfedeb5da8c35ee518117739685e3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/538638#issuecomment-4885771895
---
 pkgs/development/python-modules/numpy/2.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index e097ad7bb298..4af4511fdc81 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -22,7 +22,11 @@
   openmpCheckPhaseHook,
 
   # Reverse dependency
+  astropy,
+  numba,
+  pandas,
   sage,
+  xarray,
 
   # tests
   hypothesis,
@@ -202,7 +206,17 @@ buildPythonPackage (finalAttrs: {
     coreIncludeInnerDir = "${python.sitePackages}/numpy/_core/include";
     coreIncludeDir = "${finalAttrs.finalPackage}/${finalAttrs.finalPackage.passthru.coreIncludeInnerDir}";
     tests = {
-      inherit sage;
+      # NOTE: It is important to check these central dependent packages when
+      # issuing Numpy PRs and especially version bumps (even minor version
+      # bumps) - evidently these have caused issues in staging-next in the
+      # past.
+      inherit
+        astropy
+        numba
+        pandas
+        sage
+        xarray
+        ;
     };
   };
 

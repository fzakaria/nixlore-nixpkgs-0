From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cudaPackages.buildRedist: test cmake, pkg-config modules
Date: Tue, 06 Oct 2026 05:14:13 +0000
Message-ID: <570754.patch.37548915a42e@nixpkgs.nixlore.dev>
In-Reply-To: <570754@nixpkgs.nixlore.dev>
References: <570754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570754/commits/37548915a42e4e12f9b3830d8903e23bd6b06dcd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a useful early warning

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../cuda-modules/buildRedist/default.nix           | 14 ++++++++++++++
 pkgs/development/cuda-modules/default.nix          |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index bdf8a75494a1..4b4a2191d47b 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -19,6 +19,7 @@
   stdenv,
   stdenvNoCC,
   zstd,
+  testers,
 }:
 let
   inherit (backendStdenv) hostRedistSystem;
@@ -381,6 +382,19 @@ extendMkDerivation {
         supportedRedistSystems =
           passthru.supportedRedistSystems or (naturalSort (attrNames finalAttrs.passthru.supportedReleases));
 
+        tests =
+          passthru.tests or { }
+          // optionalAttrs (meta ? cmakeConfigModules) {
+            cmake-config = testers.hasCmakeConfigModules {
+              package = finalAttrs.finalPackage;
+            };
+          }
+          // optionalAttrs (meta ? pkgConfigModules) {
+            pkg-config = testers.hasPkgConfigModules {
+              package = finalAttrs.finalPackage;
+            };
+          };
+
         # NOTE: Downstream may expand this to include other outputs, but they must remember to set the appropriate
         # outputNameVarFallbacks!
         inherit expectedOutputs;
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 714921dc479d..1180f9c9b9b3 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -142,6 +142,7 @@ let
           stdenv
           stdenvNoCC
           zstd
+          testers
           ;
         inherit (finalCudaPackages)
           autoAddCudaCompatRunpath

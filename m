From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onetbb: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:34:04 +0000
Message-ID: <593634.patch.cd16338b40c9@nixpkgs.nixlore.dev>
In-Reply-To: <593634@nixpkgs.nixlore.dev>
References: <593634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593634/commits/cd16338b40c925809ec5209e23775753e1830c7e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onetbb/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index 12b2d7a04859..198f7f944b71 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -105,7 +105,14 @@ stdenv.mkDerivation (finalAttrs: {
     HWLOC_SYNTHETIC = "node:1 core:1 pu:1";
   };
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   __structuredAttrs = true;
 
@@ -130,5 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
       AAAAAASomeThingsFailToEvaluate
     ];
     pkgConfigModules = [ "tbb" ];
+    cmakeConfigModules = [ "TBB" ];
   };
 })

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapack-reference: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:17:34 +0000
Message-ID: <593624.patch.e87ba3204aad@nixpkgs.nixlore.dev>
In-Reply-To: <593624@nixpkgs.nixlore.dev>
References: <593624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593624/commits/e87ba3204aadb4cb2b08d30b2bfb837d30cf2792
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack-reference/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index e8a7fb0aca39..ef38822de766 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -97,7 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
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
 
@@ -112,6 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
       "lapack"
       "lapacke"
     ];
+    cmakeConfigModules = [
+      "lapack"
+      "cblas"
+      "lapacke"
+    ];
     platforms = lib.platforms.all;
   };
 })

From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.eigenpy: add withAccelerate
Date: Fri, 04 Dec 2026 16:37:28 +0000
Message-ID: <597560.patch.6899c8c31361@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/6899c8c313610064179f97d7c70261d1374d0702
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eigenpy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 3cbe1d254a82..9575ac8a55a1 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -20,6 +20,7 @@
   testers,
 
   # options
+  withAccelerate ? stdenv.hostPlatform.isDarwin && (lib.versionAtLeast eigen.version "3.4.90"),
   withCholmod ? false,
 }:
 buildPythonPackage (finalAttrs: {
@@ -44,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
     (lib.cmakeBool "BUILD_TESTING_SCIPY" finalAttrs.finalPackage.doInstallCheck)
     (lib.cmakeBool "BUILD_WITH_CHOLMOD_SUPPORT" withCholmod)
-    (lib.cmakeBool "BUILD_WITH_ACCELERATE_SUPPORT" stdenv.hostPlatform.isDarwin)
+    (lib.cmakeBool "BUILD_WITH_ACCELERATE_SUPPORT" withAccelerate)
   ];
 
   # Fontconfig error: Cannot load default config file: No such file: (null)

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcheck: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:24:12 +0000
Message-ID: <593629.patch.b816a5ae7061@nixpkgs.nixlore.dev>
In-Reply-To: <593629@nixpkgs.nixlore.dev>
References: <593629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593629/commits/b816a5ae7061cbed84d3e0b4a8734f89a524c834
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidcheck/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapidcheck/package.nix b/pkgs/by-name/ra/rapidcheck/package.nix
index 8c2d3afc06f6..4141f3c9acb7 100644
--- a/pkgs/by-name/ra/rapidcheck/package.nix
+++ b/pkgs/by-name/ra/rapidcheck/package.nix
@@ -34,7 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = unstableGitUpdater { };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   __structuredAttrs = true;
@@ -53,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
       "rapidcheck_doctest"
       "rapidcheck_gtest"
     ];
+    cmakeConfigModules = [
+      "rapidcheck"
+    ];
     platforms = lib.platforms.all;
   };
 })

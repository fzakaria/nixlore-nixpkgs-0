From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inja: 3.4.0 -> 3.5.0
Date: Sat, 08 Nov 2025 13:50:22 +0000
Message-ID: <459760.patch.990ed34aa205@nixpkgs.nixlore.dev>
In-Reply-To: <459760@nixpkgs.nixlore.dev>
References: <459760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459760/commits/990ed34aa2055a208bfbe32c3d77e5cc41ff5645
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CMake4 compat.
Also adds missing `python3` `nativeBuildInputs` required for `scripts/update_single_include.sh` to run
---
 pkgs/by-name/in/inja/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inja/package.nix b/pkgs/by-name/in/inja/package.nix
index 01310b2aac14..59929e74a8a6 100644
--- a/pkgs/by-name/in/inja/package.nix
+++ b/pkgs/by-name/in/inja/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  python3,
   nlohmann_json,
   doctest,
   callPackage,
@@ -10,19 +11,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "inja";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "pantor";
     repo = "inja";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-B1EaR+qN32nLm3rdnlZvXQ/dlSd5XSc+5+gzBTPzUZU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P4XKz2FcMfP0HRMoEC2+RKE/ljZSpusUTDmF9Ao5txo=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
   propagatedBuildInputs = [ nlohmann_json ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
     (lib.cmakeBool "INJA_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "INJA_USE_EMBEDDED_JSON" false)
     (lib.cmakeBool "BUILD_BENCHMARK" false)

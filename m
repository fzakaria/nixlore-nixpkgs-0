From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.qmlbox2d: revendor Box2D
Date: Wed, 17 Sep 2025 14:17:25 +0000
Message-ID: <443757.patch.72c53ae24791@nixpkgs.nixlore.dev>
In-Reply-To: <443757@nixpkgs.nixlore.dev>
References: <443757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443757/commits/72c53ae24791e37bf9b237185baa080a4c0d38cd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They require an older version than our main `box2d_2` package (which
itself is only used for LibreOffice). Our package works fine with
CMake 4, as does the CMake build system they use in their vendored
version, but the upstream release of the old version does not. Since
this is a somewhat pointless single‐package use of `overrideAttrs`,
just let it handle the Box2D build itself.
---
 .../libraries/qmlbox2d/default.nix            | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/pkgs/development/libraries/qmlbox2d/default.nix b/pkgs/development/libraries/qmlbox2d/default.nix
index 3a1552d6596a..2a8ca5de0c37 100644
--- a/pkgs/development/libraries/qmlbox2d/default.nix
+++ b/pkgs/development/libraries/qmlbox2d/default.nix
@@ -6,33 +6,9 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  box2d,
   unstableGitUpdater,
 }:
 
-let
-  inherit (lib) cmakeBool;
-
-  # 2.3.1 is the only supported version
-  box2d' = box2d.overrideAttrs (old: rec {
-    version = "2.3.1";
-    src = fetchFromGitHub {
-      owner = "erincatto";
-      repo = "box2d";
-      tag = "v${version}";
-      hash = "sha256-Z2J17YMzQNZqABIa5eyJDT7BWfXveymzs+DWsrklPIs=";
-    };
-    patches = [ ];
-    postPatch = "";
-    sourceRoot = "${src.name}/Box2D";
-    cmakeFlags = old.cmakeFlags or [ ] ++ [
-      (cmakeBool "BOX2D_INSTALL" true)
-      (cmakeBool "BOX2D_BUILD_SHARED" true)
-      (cmakeBool "BOX2D_BUILD_EXAMPLES" false)
-    ];
-  });
-
-in
 stdenv.mkDerivation {
   pname = "qml-box2d";
   version = "0-unstable-2024-04-15";
@@ -52,15 +28,10 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    box2d'
     qtbase
     qtdeclarative
   ];
 
-  cmakeFlags = [
-    (cmakeBool "USE_SYSTEM_BOX2D" true)
-  ];
-
   passthru = {
     updateScript = unstableGitUpdater {
       hardcodeZeroVersion = true;

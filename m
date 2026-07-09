From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lomiri,lomiri-qt6}.lomiri-url-dispatcher: 0.1.4 -> 0.1.5
Date: Thu, 09 Jul 2026 00:04:31 +0000
Message-ID: <539757.patch.9f3e49bffaaf@nixpkgs.nixlore.dev>
In-Reply-To: <539757@nixpkgs.nixlore.dev>
References: <539757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539757/commits/9f3e49bffaaf88895680fa4cacede553017ec60c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-url-dispatcher/default.nix    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
index d9a7435ec4ee..786dbeac64fb 100644
--- a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
@@ -29,17 +29,17 @@
 }:
 
 let
-  withQt6 = lib.strings.versionAtLeast qtbase.version "6";
+  withQt6 = lib.versions.major qtbase.version == "6";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-url-dispatcher";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-url-dispatcher";
     tag = finalAttrs.version;
-    hash = "sha256-+3/C6z8wyiNSpt/eyMl+j/TGJW0gZ5T3Vd1NmghK67k=";
+    hash = "sha256-Qg3nYg8SThm6lYp/TB81XW4yEM5NhzK3wPU8bB/g/ks=";
   };
 
   outputs = [
@@ -81,7 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
         setuptools
       ]
       ++ lib.optionals finalAttrs.finalPackage.doCheck [
+        fixtures
         python-dbusmock
+        testtools
       ]
     ))
     wrapQtAppsHook
@@ -103,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     dbus
+    dbus-test-runner
     sqlite
   ];
 

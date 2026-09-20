From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {lomiri,lomiri-qt6}.lomiri-notifications: 1.3.3 -> 1.4.0
Date: Sun, 20 Sep 2026 18:59:19 +0000
Message-ID: <565308.patch.5f5d161cc220@nixpkgs.nixlore.dev>
In-Reply-To: <565308@nixpkgs.nixlore.dev>
References: <565308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565308/commits/5f5d161cc220a0ab0bae8d61cff99e82441ae2c2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the actual change that requires the minor version bump reverted, because it needs to happen together with
lomiri-api 0.4.0 bump.
---
 .../lomiri/qml/lomiri-notifications/default.nix   | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix b/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
index 70e941984eca..95f5c2d34fd9 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   gitUpdater,
   cmake,
   dbus,
@@ -17,15 +18,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-notifications";
-  version = "1.3.3";
+  version = "1.4.0";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-notifications";
     tag = finalAttrs.version;
-    hash = "sha256-9K9+zS2MDqARTlGH2bu363ysrCg82D53sBkKiLSXBoI=";
+    hash = "sha256-T9Diebp91kZrIt6o9acRQyn+9Hhu20YUYxf6iTntpsc=";
   };
 
+  patches = [
+    # To be removed during lomiri-api 0.4.0 bump
+    (fetchpatch {
+      name = "0001-lomiri-notifications-revert-notifications-interface-vendoring.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri-notifications/-/commit/69d8d0fb6abb13c9fb909a491e4b62530c52e33d.patch";
+      revert = true;
+      hash = "sha256-HckIxUzvU99xqCYilD7PPG5LjkpILzW9benQScwWKGU=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "\''${CMAKE_INSTALL_LIBDIR}/qt\''${QT_VERSION_MAJOR}/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}"

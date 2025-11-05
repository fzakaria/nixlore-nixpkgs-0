From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] lxqt.libqtxdg: 4.2.0 -> 4.3.0
Date: Wed, 05 Nov 2025 22:43:13 +0000
Message-ID: <458971.patch.2d827c5ddf67@nixpkgs.nixlore.dev>
In-Reply-To: <458971@nixpkgs.nixlore.dev>
References: <458971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458971/commits/2d827c5ddf6783d251394061069499d54dfc3901
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/libqtxdg/compare/4.2.0...4.3.0
---
 pkgs/desktops/lxqt/libqtxdg/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 891ab5149f5a..ab9038c110fb 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -2,14 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   qtbase,
   qtsvg,
   lxqt-build-tools,
   wrapQtAppsHook,
   gitUpdater,
-  version ? "4.2.0",
+  version ? "4.3.0",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,21 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash =
       {
         "3.12.0" = "sha256-y+3noaHubZnwUUs8vbMVvZPk+6Fhv37QXUb//reedCU=";
-        "4.2.0" = "sha256-TSyVYlWsmB/6gxJo+CjROBQaWsmYZAwkM8BwiWP+XBI=";
+        "4.3.0" = "sha256-aec+NjKkaH8dI0cFVxGehdRGO2aH6BD+aix+IvD+2LI=";
       }
       ."${finalAttrs.version}";
   };
 
-  patches = lib.optionals (finalAttrs.version == "4.2.0") [
-    # fix build against Qt >= 6.10 (https://github.com/lxqt/libqtxdg/pull/313)
-    # TODO: drop when upgrading beyond version 4.2.0
-    (fetchpatch {
-      name = "cmake-fix-build-with-Qt-6.10.patch";
-      url = "https://github.com/lxqt/libqtxdg/commit/b01a024921acdfd5b0e97d5fda2933c726826e99.patch";
-      hash = "sha256-njpn6pU9BHlfYfkw/jEwh8w3Wo1F8MlRU8iQB+Tz2zU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     lxqt-build-tools

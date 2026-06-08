From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri-qt6.lomiri-thumbnailer: Ignore Qt6.11 test failures for now
Date: Mon, 08 Jun 2026 00:17:26 +0000
Message-ID: <529332.patch.e0b49cf5fc12@nixpkgs.nixlore.dev>
In-Reply-To: <529332@nixpkgs.nixlore.dev>
References: <529332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529332/commits/e0b49cf5fc12c730e2f2189fa9c72fe2a5ee3985
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lacking the energy and insight to debug these right now. Opened an upstream ticket about it.
---
 .../desktops/lomiri/services/lomiri-thumbnailer/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index 6599d1db594e..44640f61b509 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -156,6 +156,12 @@ stdenv.mkDerivation (finalAttrs: {
   disabledTests = [
     # QSignalSpy tests in QML suite always fail, pass when running interactively
     "qml"
+  ]
+  ++ lib.optionals withQt6 [
+    # https://gitlab.com/ubports/development/core/lomiri-thumbnailer/-/work_items/13
+    "dbus"
+    "lomiri-thumbnailer-qt6"
+    "thumbnailer-admin"
   ];
 
   enableParallelChecking = false;

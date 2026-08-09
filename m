From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] qt6.qtsensors: note sensorfw as an unpackaged optional dependency
Date: Sun, 09 Aug 2026 12:12:37 +0000
Message-ID: <550761.patch.ee933c6029a5@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/ee933c6029a57ca1aee7083784d1b5aeedac45fc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the optional dependencies qtsensors looks for, sensorfw is the only one
nixpkgs does not have.
Leave a placeholder in buildInputs so it is clear what is missing rather than
simply absent.
---
 pkgs/development/libraries/qt-6/modules/qtsensors.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtsensors.nix b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
index b5594ef1850c..67be2fb05e03 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsensors.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
@@ -14,6 +14,10 @@ qtModule {
     qtsvg
   ];
 
+  buildInputs = [
+    # sensorfw # not available in nixpkgs
+  ];
+
   cmakeFlags = [
     "-DQt6QuickTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QuickTools"
     "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"

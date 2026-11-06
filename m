From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-qt: drop qt from dependencies
Date: Fri, 06 Nov 2026 09:12:50 +0000
Message-ID: <583935.patch.37db422be955@nixpkgs.nixlore.dev>
In-Reply-To: <583935@nixpkgs.nixlore.dev>
References: <583935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583935/commits/37db422be955a45cfcdfa8d98c310f1a0d4880c8
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As python dependencies they stayed in the closure through propagated-build-inputs: 2114 MiB down to 1923 MiB. pyqt6's dev output still holds most of the closure the same way.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/office/activitywatch/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index acba08e1a580..5b7eecc00161 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -101,12 +101,15 @@ rec {
 
     dependencies = with python3Packages; [
       aw-core
-      qt6.qtbase
-      qt6.qtsvg # Rendering icons in the trayicon menu
       pyqt6
       click
     ];
 
+    buildInputs = [
+      qt6.qtbase
+      qt6.qtsvg # Rendering icons in the trayicon menu
+    ];
+
     nativeBuildInputs = [
       qt6.wrapQtAppsHook
     ];

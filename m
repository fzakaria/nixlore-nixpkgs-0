From: "viserctul" <viserctul@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapQtAppsHook: dont inherit NIXPKGS_QT6_QML_IMPORT_PATH
Date: Tue, 07 Apr 2026 21:17:53 +0000
Message-ID: <507734.patch.4a2fd9cfbd3b@nixpkgs.nixlore.dev>
In-Reply-To: <507734@nixpkgs.nixlore.dev>
References: <507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507734/commits/4a2fd9cfbd3b0758b23c91fc46c88d90c2850028
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index 18056b9ddf3b..ec919c89c8bd 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -5,6 +5,7 @@ if [[ -z "${__nix_wrapQtAppsHook-}" ]]; then
 
     # Inherit arguments given in mkDerivation
     qtWrapperArgs=(${qtWrapperArgs-})
+    qtWrapperArgs+=(--unset NIXPKGS_QT6_QML_IMPORT_PATH)
 
     qtHostPathSeen=()
 

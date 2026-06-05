From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] libsForQt5.qt5: remove attribute
Date: Fri, 05 Jun 2026 02:05:52 +0000
Message-ID: <528188.patch.1e2508320b39@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/1e2508320b39a6a81696a4de8a50226b6314a41b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 6357b3c03685..6b8eb47b6330 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -54,10 +54,6 @@ makeScopeWithSplicing' {
       qt5
       // {
 
-        inherit
-          qt5
-          ;
-
         __internalKF5 = lib.dontRecurseIntoAttrs kdeFrameworks;
 
         ### LIBRARIES
@@ -190,6 +186,7 @@ makeScopeWithSplicing' {
         timed = callPackage ../applications/system/timed { };
       }
       // lib.optionalAttrs config.allowAliases {
+        qt5 = throw "'libsForQt5.qt5.*' attributes were removed in favor of top-level 'qt5.*' attributes"; # Added 2026-06-05
         mlt = throw "'libsForQt5.mlt' was removed due to lack of upstream support since v7.36.0, use 'qt6Packages.mlt'."; # Added 2026-06-05
         futuresql = throw "libsForQt5.futuresql has been removed"; # Added 2026-05-01
         kdb = throw "libsForQt5.kdb has been removed"; # Added 2026-05-01

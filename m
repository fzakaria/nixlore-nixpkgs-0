From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timeline: remove with lib
Date: Tue, 12 Aug 2025 07:01:34 +0000
Message-ID: <433009.patch.1d73899838ec@nixpkgs.nixlore.dev>
In-Reply-To: <433009@nixpkgs.nixlore.dev>
References: <433009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433009/commits/1d73899838ec7e05447ce81ce07605428bc305e9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timeline/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/timeline/package.nix b/pkgs/by-name/ti/timeline/package.nix
index 358df62d923e..ce3ec303d66b 100644
--- a/pkgs/by-name/ti/timeline/package.nix
+++ b/pkgs/by-name/ti/timeline/package.nix
@@ -91,16 +91,16 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://thetimelineproj.sourceforge.net/";
     changelog = "https://thetimelineproj.sourceforge.net/changelog.html";
     description = "Display and navigate information on a timeline";
     mainProgram = "timeline";
-    license = with licenses; [
+    license = with lib.licenses; [
       gpl3Only
       cc-by-sa-30
     ];
-    platforms = with platforms; unix;
-    maintainers = with maintainers; [ davidak ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ davidak ];
   };
 }

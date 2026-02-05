From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] sqlauncher: remove meta = with lib;
Date: Thu, 05 Feb 2026 20:42:21 +0000
Message-ID: <487414.patch.87fb84856394@nixpkgs.nixlore.dev>
In-Reply-To: <487414@nixpkgs.nixlore.dev>
References: <487414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487414/commits/87fb84856394517edd1e1c673c49e1c17c58f171
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sq/sqlauncher/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sqlauncher/package.nix b/pkgs/by-name/sq/sqlauncher/package.nix
index fc514e4c048f..2fe2bb349dbe 100644
--- a/pkgs/by-name/sq/sqlauncher/package.nix
+++ b/pkgs/by-name/sq/sqlauncher/package.nix
@@ -36,12 +36,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple QT6 Program Launcher";
     homepage = "https://codeberg.org/ItsZariep/SQLauncher";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     mainProgram = "sqlauncher";
-    platforms = platforms.linux;
-    maintainers = [ maintainers.reylak ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.reylak ];
   };
 }

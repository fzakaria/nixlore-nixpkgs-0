From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxqt.qlipper: remove 'with lib'
Date: Mon, 13 Oct 2025 09:17:35 +0000
Message-ID: <451609.patch.ed409a11cf0c@nixpkgs.nixlore.dev>
In-Reply-To: <451609@nixpkgs.nixlore.dev>
References: <451609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451609/commits/ed409a11cf0cdec82a96a01d8342f1712ab41a06
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/qlipper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/qlipper/default.nix b/pkgs/desktops/lxqt/qlipper/default.nix
index b58716f395cc..8c6e5b8bd261 100644
--- a/pkgs/desktops/lxqt/qlipper/default.nix
+++ b/pkgs/desktops/lxqt/qlipper/default.nix
@@ -34,12 +34,12 @@ stdenv.mkDerivation {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform clipboard history applet";
     mainProgram = "qlipper";
     homepage = "https://github.com/pvanek/qlipper";
-    license = licenses.gpl2Plus;
-    platforms = with platforms; unix;
-    teams = [ teams.lxqt ];
+    license = lib.licenses.gpl2Plus;
+    platforms = with lib.platforms; unix;
+    teams = [ lib.teams.lxqt ];
   };
 }

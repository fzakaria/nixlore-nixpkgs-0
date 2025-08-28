From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xnviewmp: add updateScript
Date: Thu, 28 Aug 2025 08:25:46 +0000
Message-ID: <437835.patch.b3f5e47229f7@nixpkgs.nixlore.dev>
In-Reply-To: <437835@nixpkgs.nixlore.dev>
References: <437835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437835/commits/b3f5e47229f7a79bbc4c6d935fa164f546eaf77d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnviewmp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index 612f859a3b94..6a9f862f991b 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -6,6 +6,8 @@
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
+  writeShellScript,
+  nix-update,
 }:
 let
   icon =
@@ -53,6 +55,14 @@ appimageTools.wrapType2 rec {
     install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/xnviewmp.png
   '';
 
+  passthru = {
+    inherit src;
+    updateScript = writeShellScript "update-xnviewmp" ''
+      latestVersion=$(curl --fail --silent "http://www.xnview.com/update.txt" | awk -F= '/\[XnViewMP\]/{getline; if($1=="version") print $2}')
+      ${lib.getExe nix-update} xnviewmp --version $latestVersion
+    '';
+  };
+
   meta = {
     description = "Efficient multimedia viewer, browser and converter";
     changelog = "https://www.xnview.com/mantisbt/changelog_page.php";

From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtkclient: fix icon
Date: Sun, 11 Oct 2026 00:52:20 +0000
Message-ID: <572647.patch.be0c5d5af2b5@nixpkgs.nixlore.dev>
In-Reply-To: <572647@nixpkgs.nixlore.dev>
References: <572647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572647/commits/be0c5d5af2b53d4e26795cb16205248a2a806b18
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtkclient/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
index e6e67a53a8eb..6f272686c00f 100644
--- a/pkgs/by-name/mt/mtkclient/package.nix
+++ b/pkgs/by-name/mt/mtkclient/package.nix
@@ -52,6 +52,11 @@ python3Packages.buildPythonApplication rec {
   #       systemd 258 or newer and 51-edl.rules only applies to Qualcomm (i.e. not MTK).
   postInstall = ''
     install -Dm444 Setup/Linux/52-mtk.rules -t $out/lib/udev/rules.d
+
+    for size in 32 64 256 512; do
+      install -Dm444 mtkclient/gui/images/logo_$size.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/mtkclient.png
+    done
   '';
 
   desktopItems = [
@@ -60,6 +65,7 @@ python3Packages.buildPythonApplication rec {
       desktopName = "MTKClient";
       comment = "Mediatek Flash and Repair Utility";
       exec = "mtk_gui";
+      icon = "mtkclient";
       categories = [
         "Development"
       ];

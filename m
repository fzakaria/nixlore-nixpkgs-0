From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] Fix
Date: Sun, 28 Sep 2025 16:07:55 +0000
Message-ID: <446934.patch.1c945bb747e7@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/1c945bb747e79e36a22a9aa77f2f4590356cb75f
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtail/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index b74171fdefb7..e3e5fd963dd3 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -64,12 +64,13 @@ buildPythonPackage rec {
 
   doCheck = true;
 
+  XDG_DATA_DIRS = "${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-48.0/";
+
   installCheckPhase = ''
     export HOME=$(mktemp -d)
+    ${glib.bin}/bin/gsettings set org.gnome.desktop.interface toolkit-accessibility true
   '';
 
-  XDG_DATA_DIRS = "${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-48.0/";
-
   #checkPhase = ''
   #  python -c 'from dogtail.tree import root, Node'
   #'';

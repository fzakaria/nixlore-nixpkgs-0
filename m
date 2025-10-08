From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytrainer: Upgrade to webkitgtk_4_1
Date: Wed, 08 Oct 2025 21:36:07 +0000
Message-ID: <450075.patch.bcb8143947a5@nixpkgs.nixlore.dev>
In-Reply-To: <450075@nixpkgs.nixlore.dev>
References: <450075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450075/commits/bcb8143947a5f00e1eb4f1ebca6d9d29b3535421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/450065
---
 pkgs/by-name/py/pytrainer/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pytrainer/package.nix b/pkgs/by-name/py/pytrainer/package.nix
index 6d9df2aae00c..28c03760ab0d 100644
--- a/pkgs/by-name/py/pytrainer/package.nix
+++ b/pkgs/by-name/py/pytrainer/package.nix
@@ -12,7 +12,7 @@
   perl,
   sqlite,
   tzdata,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   wrapGAppsHook3,
   xvfb-run,
 }:
@@ -60,7 +60,7 @@ python.pkgs.buildPythonApplication rec {
   buildInputs = [
     sqlite
     gtk3
-    webkitgtk_4_0
+    webkitgtk_4_1
     glib-networking
     adwaita-icon-theme
     gdk-pixbuf
@@ -89,6 +89,10 @@ python.pkgs.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace pytrainer/platform.py \
         --replace-fail 'sys.prefix' "\"$out\""
+
+    # https://github.com/pytrainer/pytrainer/pull/281
+    substituteInPlace pytrainer/extensions/mapviewer.py \
+        --replace-fail "gi.require_version('WebKit2', '4.0')" "gi.require_version('WebKit2', '4.1')"
   '';
 
   checkPhase = ''

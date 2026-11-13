From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libopenshot-qt: load qtsvg plugin
Date: Fri, 13 Nov 2026 12:53:26 +0000
Message-ID: <587660.patch.79c44c2750b3@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660/commits/79c44c2750b372b3639c78749d5df9abb3a03ea7
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The export dialog requires the qtsvg plugin, which we supply via
QT_PLUGIN_PATH.
---
 pkgs/by-name/op/openshot-qt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index ff1bc60b15fc..8beb7fdfb1c1 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -6,6 +6,7 @@
   libopenshot,
   wrapGAppsHook3,
   python3Packages,
+  qt6,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -48,7 +49,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # imports qt_api.py from its own site-packages directory
   postFixup = ''
     wrapProgram $out/bin/openshot-qt \
-      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}/openshot_qt"
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}/openshot_qt" \
+      --prefix QT_PLUGIN_PATH : "${qt6.qtsvg}/${qt6.qtbase.qtPluginPrefix}"
   '';
 
   passthru = {

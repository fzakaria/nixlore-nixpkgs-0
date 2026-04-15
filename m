From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-mpv-shim: Clean up
Date: Wed, 15 Apr 2026 08:21:59 +0000
Message-ID: <510219.patch.363702c5c5eb@nixpkgs.nixlore.dev>
In-Reply-To: <510219@nixpkgs.nixlore.dev>
References: <510219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510219/commits/363702c5c5eb911b33bc3188a5aa14ddafc3ac75
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/jellyfin-mpv-shim/default.nix        | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
index 3a1658a70d2e..78b2343ee6dc 100644
--- a/pkgs/applications/video/jellyfin-mpv-shim/default.nix
+++ b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
@@ -13,6 +13,7 @@
   python,
   python-mpv-jsonipc,
   pywebview,
+  setuptools,
   tkinter,
   wrapGAppsHook3,
 }:
@@ -20,7 +21,7 @@
 buildPythonApplication rec {
   pname = "jellyfin-mpv-shim";
   version = "2.9.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -33,7 +34,9 @@ buildPythonApplication rec {
     gobject-introspection
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     jellyfin-apiclient-python
     mpv
     pillow
@@ -61,12 +64,12 @@ buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
-      --replace "check_updates: bool = True" "check_updates: bool = False" \
-      --replace "notify_updates: bool = True" "notify_updates: bool = False"
+      --replace-fail "check_updates: bool = True" "check_updates: bool = False" \
+      --replace-fail "notify_updates: bool = True" "notify_updates: bool = False"
     # python-mpv renamed to mpv with 1.0.4
     substituteInPlace setup.py \
-      --replace "python-mpv" "mpv" \
-      --replace "mpv-jsonipc" "python_mpv_jsonipc"
+      --replace-fail "python-mpv" "mpv" \
+      --replace-fail "mpv-jsonipc" "python_mpv_jsonipc"
   '';
 
   # Install all the icons for the desktop item
@@ -84,8 +87,6 @@ buildPythonApplication rec {
   '';
   dontWrapGApps = true;
 
-  # no tests
-  doCheck = false;
   pythonImportsCheck = [ "jellyfin_mpv_shim" ];
 
   desktopItems = [
@@ -113,6 +114,7 @@ buildPythonApplication rec {
       to prevent needless transcoding of your media files on the server. The player also has
       advanced features, such as bulk subtitle updates and launching commands on events.
     '';
+    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${version}";
     license = with lib.licenses; [
       # jellyfin-mpv-shim
       gpl3Only

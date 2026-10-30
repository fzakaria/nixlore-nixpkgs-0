From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] jellyfin-mpv-shim: clean up
Date: Fri, 30 Oct 2026 15:50:06 +0000
Message-ID: <581026.patch.f8aa4ccef371@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/f8aa4ccef371a034cf3b2f3c1200b9f4bd22f161
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 27 +++++++------------
 1 file changed, 9 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index 6fc1f51d7531..f7e5562abb1c 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -6,8 +6,7 @@
   mpv,
   wrapGAppsHook3,
 }:
-
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "jellyfin-mpv-shim";
   version = "3.3.0";
   pyproject = true;
@@ -15,7 +14,7 @@ python3Packages.buildPythonApplication rec {
   # contains shaderpacks
   src = fetchPypi {
     pname = "jellyfin_mpv_shim";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-GAdTaLM+Lb0RKcAzdlU3c9aEttv9533M7dyvQAbKezk=";
   };
 
@@ -32,33 +31,25 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     jellyfin-apiclient-python
     python3Packages.mpv
+    pillow
+    pygobject3
     python-mpv-jsonipc
     requests
 
-    # gui dependencies
-    pillow
+    # systray dependency
     pystray
 
     # discord rich presence dependency
     pypresence
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-
-    # remove jellyfin_mpv_shim/win_utils.py:
-    #   ModuleNotFoundError: No module named 'win32gui'
-    rm jellyfin_mpv_shim/win_utils.py
-  '';
-
   postPatch = ''
     substituteInPlace jellyfin_mpv_shim/conf.py \
       --replace-fail "check_updates: bool = True" "check_updates: bool = False" \
       --replace-fail 'notify_updates: str = "default"' 'notify_updates: str = "disabled"'
-    # python-mpv renamed to mpv with 1.0.4
+    # python-mpv renamed to mpv with 1.0.3
     substituteInPlace pyproject.toml \
-      --replace-fail "python-mpv" "mpv" \
-      --replace-fail "mpv-jsonipc" "python_mpv_jsonipc"
+      --replace-fail '"python-mpv>=' '"mpv>='
   '';
 
   postInstall = ''
@@ -95,7 +86,7 @@ python3Packages.buildPythonApplication rec {
       to prevent needless transcoding of your media files on the server. The player also has
       advanced features, such as bulk subtitle updates and launching commands on events.
     '';
-    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${version}";
+    changelog = "https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v${finalAttrs.version}";
     license =
       with lib.licenses;
       AND [
@@ -115,4 +106,4 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "jellyfin-mpv-shim";
     platforms = lib.platforms.linux;
   };
-}
+})

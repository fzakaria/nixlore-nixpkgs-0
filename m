From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] jellyfin-mpv-shim: add mpv to PATH for the external backend
Date: Fri, 30 Oct 2026 15:50:04 +0000
Message-ID: <581026.patch.391a987f83b0@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/391a987f83b0776adc11831026cc72685b72f95c
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-mpv-shim/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
index b5734baa53b2..a76a11f93037 100644
--- a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
+++ b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchPypi,
   gobject-introspection,
+  mpv,
   wrapGAppsHook3,
 }:
 
@@ -30,7 +31,7 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     jellyfin-apiclient-python
-    mpv
+    python3Packages.mpv
     python-mpv-jsonipc
     requests
 
@@ -69,6 +70,13 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ mpv ])
+  ];
+
   # needed for pystray to access appindicator using GI
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")

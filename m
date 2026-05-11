From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] plex-mpv-shim: migrate to by-name
Date: Mon, 11 May 2026 22:16:02 +0000
Message-ID: <519173.patch.28ddeb91e164@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/28ddeb91e1645a04a360d2a9edd5b8ced4430055
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/plex-mpv-shim/default.nix           | 64 -------------------
 pkgs/by-name/pl/plex-mpv-shim/package.nix     | 58 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/video/plex-mpv-shim/default.nix
 create mode 100644 pkgs/by-name/pl/plex-mpv-shim/package.nix

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
deleted file mode 100644
index 7044f915d016..000000000000
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  fetchpatch,
-  python,
-  mpv,
-  requests,
-  python-mpv-jsonipc,
-  pystray,
-  tkinter,
-  wrapGAppsHook3,
-  gobject-introspection,
-  mpv-shim-default-shaders,
-}:
-
-buildPythonApplication {
-  pname = "plex-mpv-shim";
-  version = "1.11.0-unstable-2025-03-17";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "iwalton3";
-    repo = "plex-mpv-shim";
-    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
-    hash = "sha256-tk+bIS93Y726sbrRXEyS7+4ku+g40Z7Aj0++wItjW2s=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  propagatedBuildInputs = [
-    mpv
-    requests
-    python-mpv-jsonipc
-    pystray
-    tkinter
-  ];
-
-  # needed for pystray to access appindicator using GI
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-  dontWrapGApps = true;
-
-  postInstall = ''
-    # put link to shaders where upstream package expects them
-    ln -s ${mpv-shim-default-shaders}/share/mpv-shim-default-shaders $out/${python.sitePackages}/plex_mpv_shim/default_shader_pack
-  '';
-
-  # does not contain tests
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/iwalton3/plex-mpv-shim";
-    description = "Allows casting of videos to MPV via the Plex mobile and web app";
-    maintainers = with lib.maintainers; [ devusb ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "plex-mpv-shim";
-  };
-}
diff --git a/pkgs/by-name/pl/plex-mpv-shim/package.nix b/pkgs/by-name/pl/plex-mpv-shim/package.nix
new file mode 100644
index 000000000000..d64d6a361cbc
--- /dev/null
+++ b/pkgs/by-name/pl/plex-mpv-shim/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  python3,
+  wrapGAppsHook3,
+  gobject-introspection,
+  mpv-shim-default-shaders,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "plex-mpv-shim";
+  version = "1.11.0-unstable-2025-03-17";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "iwalton3";
+    repo = "plex-mpv-shim";
+    rev = "fb1f1f3325285e33f9ce3425e9361f5f99277d9a"; # Fetch from this commit to include fixes for python library issues. Should be reverted to release 1.12.0
+    hash = "sha256-tk+bIS93Y726sbrRXEyS7+4ku+g40Z7Aj0++wItjW2s=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.mpv
+    python3Packages.requests
+    python3Packages.python-mpv-jsonipc
+    python3Packages.pystray
+    python3Packages.tkinter
+  ];
+
+  # needed for pystray to access appindicator using GI
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+  dontWrapGApps = true;
+
+  postInstall = ''
+    # put link to shaders where upstream package expects them
+    ln -s ${mpv-shim-default-shaders}/share/mpv-shim-default-shaders $out/${python3.sitePackages}/plex_mpv_shim/default_shader_pack
+  '';
+
+  # does not contain tests
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/iwalton3/plex-mpv-shim";
+    description = "Allows casting of videos to MPV via the Plex mobile and web app";
+    maintainers = with lib.maintainers; [ devusb ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "plex-mpv-shim";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f92db11ff8..5436d3965c68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9839,8 +9839,6 @@ with pkgs;
 
   inherit (pidginPackages) pidgin;
 
-  plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
-
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
   profanity = callPackage ../applications/networking/instant-messengers/profanity (

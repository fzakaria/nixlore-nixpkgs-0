From: "Finn Brandt" <finn2003minicooper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-wayland-hotkeys: init at 1.1.0
Date: Wed, 03 Dec 2025 16:45:18 +0000
Message-ID: <467529.patch.d6931c4632f2@nixpkgs.nixlore.dev>
In-Reply-To: <467529@nixpkgs.nixlore.dev>
References: <467529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467529/commits/d6931c4632f295a595d69f8ee76170ae03667e4d
X-GitHub-Login: TERRORW0LF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../plugins/obs-wayland-hotkeys/default.nix   | 41 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 5eeb4b7d0c90..7619fdc1e4eb 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -106,6 +106,8 @@
 
   obs-vnc = callPackage ./obs-vnc.nix { };
 
+  obs-wayland-hotkeys = qt6Packages.callPackage ./obs-wayland-hotkeys { };
+
   obs-websocket = qt6Packages.callPackage ./obs-websocket.nix { }; # Websocket 4.x compatibility for OBS Studio 28+
 
   pixel-art = callPackage ./pixel-art.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
new file mode 100644
index 000000000000..d28807edc33f
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  pkg-config,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttr: {
+  pname = "obs-wayland-hotkeys";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "leia-uwu";
+    repo = "obs-wayland-hotkeys";
+    tag = "v${finalAttr.version}";
+    hash = "sha256-vOQfOEAnxn5vCaWpwDED1C107BB/d7T10kmKTXJ4k8k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    obs-studio
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
+    homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
+    maintainers = with lib.maintainers; [ terrorw0lf ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+})

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/44] i3lock: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:48 +0000
Message-ID: <491803.patch.415dbc3303c4@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/415dbc3303c4d6eb689732bd966192d84e296284
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock.nix | 68 ------------------
 pkgs/by-name/i3/i3lock/package.nix            | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 72 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/lock.nix
 create mode 100644 pkgs/by-name/i3/i3lock/package.nix

diff --git a/pkgs/applications/window-managers/i3/lock.nix b/pkgs/applications/window-managers/i3/lock.nix
deleted file mode 100644
index e996b27c4657..000000000000
--- a/pkgs/applications/window-managers/i3/lock.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  libxcb,
-  libxcb-keysyms,
-  libxcb-image,
-  xcbutilxrm,
-  pam,
-  libx11,
-  libev,
-  cairo,
-  libxkbcommon,
-  libxkbfile,
-  libxcb-util,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "i3lock";
-  version = "2.15";
-
-  src = fetchFromGitHub {
-    owner = "i3";
-    repo = "i3lock";
-    rev = version;
-    sha256 = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
-  };
-
-  separateDebugInfo = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-  buildInputs = [
-    libxcb
-    libxcb-keysyms
-    libxcb-image
-    xcbutilxrm
-    pam
-    libx11
-    libev
-    cairo
-    libxkbcommon
-    libxkbfile
-    libxcb-util
-  ];
-
-  meta = {
-    description = "Simple screen locker like slock";
-    longDescription = ''
-      Simple screen locker. After locking, a colored background (default: white) or
-      a configurable image is shown, and a ring-shaped unlock-indicator gives feedback
-      for every keystroke. After entering your password, the screen is unlocked again.
-    '';
-    homepage = "https://i3wm.org/i3lock/";
-    maintainers = with lib.maintainers; [
-      malyn
-    ];
-    mainProgram = "i3lock";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-  };
-
-}
diff --git a/pkgs/by-name/i3/i3lock/package.nix b/pkgs/by-name/i3/i3lock/package.nix
new file mode 100644
index 000000000000..bb523a8957d9
--- /dev/null
+++ b/pkgs/by-name/i3/i3lock/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libxcb,
+  libxcb-keysyms,
+  libxcb-image,
+  xcbutilxrm,
+  pam,
+  libx11,
+  libev,
+  libxkbcommon,
+  libxkbfile,
+  libxcb-util,
+  cairo,
+}:
+let
+  cairo' = cairo.override {
+    xcbSupport = true;
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "i3lock";
+  version = "2.15";
+
+  src = fetchFromGitHub {
+    owner = "i3";
+    repo = "i3lock";
+    rev = version;
+    sha256 = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
+  };
+
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    libxcb
+    libxcb-keysyms
+    libxcb-image
+    xcbutilxrm
+    pam
+    libx11
+    libev
+    cairo'
+    libxkbcommon
+    libxkbfile
+    libxcb-util
+  ];
+
+  meta = {
+    description = "Simple screen locker like slock";
+    longDescription = ''
+      Simple screen locker. After locking, a colored background (default: white) or
+      a configurable image is shown, and a ring-shaped unlock-indicator gives feedback
+      for every keystroke. After entering your password, the screen is unlocked again.
+    '';
+    homepage = "https://i3wm.org/i3lock/";
+    maintainers = with lib.maintainers; [
+      malyn
+    ];
+    mainProgram = "i3lock";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5675f04cf75c..1315f6b51ac5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9535,10 +9535,6 @@ with pkgs;
 
   i3ipc-glib = callPackage ../applications/window-managers/i3/i3ipc-glib.nix { };
 
-  i3lock = callPackage ../applications/window-managers/i3/lock.nix {
-    cairo = cairo.override { xcbSupport = true; };
-  };
-
   i3lock-blur = callPackage ../applications/window-managers/i3/lock-blur.nix { };
 
   i3lock-color = callPackage ../applications/window-managers/i3/lock-color.nix { };

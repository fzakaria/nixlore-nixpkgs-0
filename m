From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] i3lock-color: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:18 +0000
Message-ID: <491803.patch.7aa7abbc3135@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/7aa7abbc3135db1827adaa7933eb78e628f76309
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/lock-color.nix         | 97 -------------------
 pkgs/by-name/i3/i3lock-color/package.nix      | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 97 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/lock-color.nix
 create mode 100644 pkgs/by-name/i3/i3lock-color/package.nix

diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
deleted file mode 100644
index 4de1997717c3..000000000000
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  libxcb,
-  libxcb-keysyms,
-  libxcb-image,
-  pam,
-  libx11,
-  libev,
-  cairo,
-  libxkbcommon,
-  libxkbfile,
-  libjpeg_turbo,
-  xcbutilxrm,
-  libxcb-util,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.13.c.5";
-  pname = "i3lock-color";
-
-  src = fetchFromGitHub {
-    owner = "PandorasFox";
-    repo = "i3lock-color";
-    rev = version;
-    sha256 = "sha256-fuLeglRif2bruyQRqiL3nm3q6qxoHcPdVdL+QjGBR/k=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  buildInputs = [
-    libxcb
-    libxcb-keysyms
-    libxcb-image
-    pam
-    libx11
-    libev
-    cairo
-    libxkbcommon
-    libxkbfile
-    libjpeg_turbo
-    xcbutilxrm
-    libxcb-util
-  ];
-
-  makeFlags = [ "all" ];
-  preInstall = ''
-    mkdir -p $out/share/man/man1
-  '';
-  installFlags = [
-    "PREFIX=\${out}"
-    "SYSCONFDIR=\${out}/etc"
-    "MANDIR=\${out}/share/man"
-  ];
-  postInstall = ''
-    mv $out/bin/i3lock $out/bin/i3lock-color
-    ln -s $out/bin/i3lock-color $out/bin/i3lock
-    mv $out/share/man/man1/i3lock.1 $out/share/man/man1/i3lock-color.1
-    sed -i 's/\(^\|\s\|"\)i3lock\(\s\|$\)/\1i3lock-color\2/g' $out/share/man/man1/i3lock-color.1
-  '';
-  meta = {
-    description = "Simple screen locker like slock, enhanced version with extra configuration options";
-    longDescription = ''
-      Simple screen locker. After locking, a colored background (default: white) or
-      a configurable image is shown, and a ring-shaped unlock-indicator gives feedback
-      for every keystroke. After entering your password, the screen is unlocked again.
-
-      i3lock-color is forked from i3lock (https://i3wm.org/i3lock/) with the following
-      enhancements / additional configuration options:
-
-      - indicator:
-        - shape: ring or bar
-        - size: configurable
-        - all colors: configurable
-        - all texts: configurable
-        - visibility: can be always visible, can be restricted to some screens
-
-      - background: optionally show a blurred screen instead of a single color
-
-      - more information: show text at configurable positions:
-        - clock: time/date with configurable format
-        - keyboard-layout
-    '';
-    homepage = "https://github.com/PandorasFox/i3lock-color";
-    maintainers = with lib.maintainers; [ malyn ];
-    mainProgram = "i3lock-color";
-    license = lib.licenses.bsd3;
-
-    platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/i3/i3lock-color/package.nix b/pkgs/by-name/i3/i3lock-color/package.nix
new file mode 100644
index 000000000000..4de1997717c3
--- /dev/null
+++ b/pkgs/by-name/i3/i3lock-color/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libxcb,
+  libxcb-keysyms,
+  libxcb-image,
+  pam,
+  libx11,
+  libev,
+  cairo,
+  libxkbcommon,
+  libxkbfile,
+  libjpeg_turbo,
+  xcbutilxrm,
+  libxcb-util,
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.13.c.5";
+  pname = "i3lock-color";
+
+  src = fetchFromGitHub {
+    owner = "PandorasFox";
+    repo = "i3lock-color";
+    rev = version;
+    sha256 = "sha256-fuLeglRif2bruyQRqiL3nm3q6qxoHcPdVdL+QjGBR/k=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    libxcb
+    libxcb-keysyms
+    libxcb-image
+    pam
+    libx11
+    libev
+    cairo
+    libxkbcommon
+    libxkbfile
+    libjpeg_turbo
+    xcbutilxrm
+    libxcb-util
+  ];
+
+  makeFlags = [ "all" ];
+  preInstall = ''
+    mkdir -p $out/share/man/man1
+  '';
+  installFlags = [
+    "PREFIX=\${out}"
+    "SYSCONFDIR=\${out}/etc"
+    "MANDIR=\${out}/share/man"
+  ];
+  postInstall = ''
+    mv $out/bin/i3lock $out/bin/i3lock-color
+    ln -s $out/bin/i3lock-color $out/bin/i3lock
+    mv $out/share/man/man1/i3lock.1 $out/share/man/man1/i3lock-color.1
+    sed -i 's/\(^\|\s\|"\)i3lock\(\s\|$\)/\1i3lock-color\2/g' $out/share/man/man1/i3lock-color.1
+  '';
+  meta = {
+    description = "Simple screen locker like slock, enhanced version with extra configuration options";
+    longDescription = ''
+      Simple screen locker. After locking, a colored background (default: white) or
+      a configurable image is shown, and a ring-shaped unlock-indicator gives feedback
+      for every keystroke. After entering your password, the screen is unlocked again.
+
+      i3lock-color is forked from i3lock (https://i3wm.org/i3lock/) with the following
+      enhancements / additional configuration options:
+
+      - indicator:
+        - shape: ring or bar
+        - size: configurable
+        - all colors: configurable
+        - all texts: configurable
+        - visibility: can be always visible, can be restricted to some screens
+
+      - background: optionally show a blurred screen instead of a single color
+
+      - more information: show text at configurable positions:
+        - clock: time/date with configurable format
+        - keyboard-layout
+    '';
+    homepage = "https://github.com/PandorasFox/i3lock-color";
+    maintainers = with lib.maintainers; [ malyn ];
+    mainProgram = "i3lock-color";
+    license = lib.licenses.bsd3;
+
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c8c3200e689..cc55b72aab80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3lock-color = callPackage ../applications/window-managers/i3/lock-color.nix { };
-
   i3lock-fancy = callPackage ../applications/window-managers/i3/lock-fancy.nix { };
 
   i3lock-fancy-rapid = callPackage ../applications/window-managers/i3/lock-fancy-rapid.nix { };

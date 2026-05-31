From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lemonbar,lemonbar-xft}: move to by-name
Date: Sun, 31 May 2026 14:02:20 +0000
Message-ID: <526372.patch.b6ee01aa6344@nixpkgs.nixlore.dev>
In-Reply-To: <526372@nixpkgs.nixlore.dev>
References: <526372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526372/commits/b6ee01aa6344b881bbec9b6f26699519e64d39ea
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25da47049d5925e7d67329d642fc3fe087d24e36)
---
 .../window-managers/lemonbar/default.nix      | 41 -------------------
 .../window-managers/lemonbar/xft.nix          | 40 ------------------
 pkgs/by-name/le/lemonbar-xft/package.nix      | 40 ++++++++++++++++++
 pkgs/by-name/le/lemonbar/package.nix          | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 81 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/lemonbar/default.nix
 delete mode 100644 pkgs/applications/window-managers/lemonbar/xft.nix
 create mode 100644 pkgs/by-name/le/lemonbar-xft/package.nix
 create mode 100644 pkgs/by-name/le/lemonbar/package.nix

diff --git a/pkgs/applications/window-managers/lemonbar/default.nix b/pkgs/applications/window-managers/lemonbar/default.nix
deleted file mode 100644
index 3aa0b1dbdfe4..000000000000
--- a/pkgs/applications/window-managers/lemonbar/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perl,
-  libxcb,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lemonbar";
-  version = "1.5";
-
-  src = fetchFromGitHub {
-    owner = "LemonBoy";
-    repo = "bar";
-    rev = "v${version}";
-    sha256 = "sha256-OLhgu0kmMZhjv/VST8AXvIH+ysMq72m4TEOypdnatlU=";
-  };
-
-  buildInputs = [
-    libxcb
-    perl
-  ];
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
-  ];
-
-  meta = {
-    description = "Lightweight xcb based bar";
-    homepage = "https://github.com/LemonBoy/bar";
-    maintainers = with lib.maintainers; [
-      meisternu
-      moni
-    ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    mainProgram = "lemonbar";
-  };
-}
diff --git a/pkgs/applications/window-managers/lemonbar/xft.nix b/pkgs/applications/window-managers/lemonbar/xft.nix
deleted file mode 100644
index f288bf4ee0fb..000000000000
--- a/pkgs/applications/window-managers/lemonbar/xft.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perl,
-  libxcb,
-  libxft,
-}:
-
-stdenv.mkDerivation {
-  pname = "lemonbar-xft";
-  version = "unstable-2020-09-10";
-
-  src = fetchFromGitHub {
-    owner = "drscream";
-    repo = "lemonbar-xft";
-    rev = "481e12363e2a0fe0ddd2176a8e003392be90ed02";
-    sha256 = "sha256-BNYBbUouqqsRQaPkpg+UKg62IV9uI34gKJuiAM94CBU=";
-  };
-
-  buildInputs = [
-    libxcb
-    libxft
-    perl
-  ];
-
-  installFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
-  ];
-
-  meta = {
-    description = "Lightweight xcb based bar with XFT-support";
-    mainProgram = "lemonbar";
-    homepage = "https://github.com/drscream/lemonbar-xft";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ moni ];
-  };
-}
diff --git a/pkgs/by-name/le/lemonbar-xft/package.nix b/pkgs/by-name/le/lemonbar-xft/package.nix
new file mode 100644
index 000000000000..f288bf4ee0fb
--- /dev/null
+++ b/pkgs/by-name/le/lemonbar-xft/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  libxcb,
+  libxft,
+}:
+
+stdenv.mkDerivation {
+  pname = "lemonbar-xft";
+  version = "unstable-2020-09-10";
+
+  src = fetchFromGitHub {
+    owner = "drscream";
+    repo = "lemonbar-xft";
+    rev = "481e12363e2a0fe0ddd2176a8e003392be90ed02";
+    sha256 = "sha256-BNYBbUouqqsRQaPkpg+UKg62IV9uI34gKJuiAM94CBU=";
+  };
+
+  buildInputs = [
+    libxcb
+    libxft
+    perl
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  meta = {
+    description = "Lightweight xcb based bar with XFT-support";
+    mainProgram = "lemonbar";
+    homepage = "https://github.com/drscream/lemonbar-xft";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ moni ];
+  };
+}
diff --git a/pkgs/by-name/le/lemonbar/package.nix b/pkgs/by-name/le/lemonbar/package.nix
new file mode 100644
index 000000000000..3aa0b1dbdfe4
--- /dev/null
+++ b/pkgs/by-name/le/lemonbar/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  libxcb,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lemonbar";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "LemonBoy";
+    repo = "bar";
+    rev = "v${version}";
+    sha256 = "sha256-OLhgu0kmMZhjv/VST8AXvIH+ysMq72m4TEOypdnatlU=";
+  };
+
+  buildInputs = [
+    libxcb
+    perl
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+  ];
+
+  meta = {
+    description = "Lightweight xcb based bar";
+    homepage = "https://github.com/LemonBoy/bar";
+    maintainers = with lib.maintainers; [
+      meisternu
+      moni
+    ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "lemonbar";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3866d502a69d..af8a29ee7200 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9478,10 +9478,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  lemonbar = callPackage ../applications/window-managers/lemonbar { };
-
-  lemonbar-xft = callPackage ../applications/window-managers/lemonbar/xft.nix { };
-
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
   libreoffice = hiPrio libreoffice-still;

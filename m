From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/44] i3-easyfocus: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:04 +0000
Message-ID: <491803.patch.2f42a8c42d2c@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/2f42a8c42d2c0a992c8c7998c162588ef1cb8846
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/easyfocus.nix          | 49 -------------------
 pkgs/by-name/i3/i3-easyfocus/package.nix      | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/easyfocus.nix
 create mode 100644 pkgs/by-name/i3/i3-easyfocus/package.nix

diff --git a/pkgs/applications/window-managers/i3/easyfocus.nix b/pkgs/applications/window-managers/i3/easyfocus.nix
deleted file mode 100644
index 7689be9806e0..000000000000
--- a/pkgs/applications/window-managers/i3/easyfocus.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  xorgproto,
-  libxcb,
-  libxcb-keysyms,
-  libx11,
-  i3ipc-glib,
-  glib,
-}:
-
-stdenv.mkDerivation {
-  pname = "i3easyfocus";
-  version = "20190411";
-
-  src = fetchFromGitHub {
-    owner = "cornerman";
-    repo = "i3-easyfocus";
-    rev = "fffb468f7274f9d7c9b92867c8cb9314ec6cf81a";
-    sha256 = "1db23vzzmp0hnfss1fkd80za6d2pajx7hdwikw50pk95jq0w8wfm";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libxcb
-    libxcb-keysyms
-    xorgproto
-    libx11.dev
-    i3ipc-glib
-    glib.dev
-  ];
-
-  # Makefile has no rule for 'install'
-  installPhase = ''
-    mkdir -p $out/bin
-    cp i3-easyfocus $out/bin
-  '';
-
-  meta = {
-    description = "Focus and select windows in i3";
-    mainProgram = "i3-easyfocus";
-    homepage = "https://github.com/cornerman/i3-easyfocus";
-    maintainers = with lib.maintainers; [ teto ];
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3-easyfocus/package.nix b/pkgs/by-name/i3/i3-easyfocus/package.nix
new file mode 100644
index 000000000000..7689be9806e0
--- /dev/null
+++ b/pkgs/by-name/i3/i3-easyfocus/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xorgproto,
+  libxcb,
+  libxcb-keysyms,
+  libx11,
+  i3ipc-glib,
+  glib,
+}:
+
+stdenv.mkDerivation {
+  pname = "i3easyfocus";
+  version = "20190411";
+
+  src = fetchFromGitHub {
+    owner = "cornerman";
+    repo = "i3-easyfocus";
+    rev = "fffb468f7274f9d7c9b92867c8cb9314ec6cf81a";
+    sha256 = "1db23vzzmp0hnfss1fkd80za6d2pajx7hdwikw50pk95jq0w8wfm";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libxcb
+    libxcb-keysyms
+    xorgproto
+    libx11.dev
+    i3ipc-glib
+    glib.dev
+  ];
+
+  # Makefile has no rule for 'install'
+  installPhase = ''
+    mkdir -p $out/bin
+    cp i3-easyfocus $out/bin
+  '';
+
+  meta = {
+    description = "Focus and select windows in i3";
+    mainProgram = "i3-easyfocus";
+    homepage = "https://github.com/cornerman/i3-easyfocus";
+    maintainers = with lib.maintainers; [ teto ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90e5728bc10d..7d1162170635 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-easyfocus = callPackage ../applications/window-managers/i3/easyfocus.nix { };
-
   i3-layout-manager = callPackage ../applications/window-managers/i3/layout-manager.nix { };
 
   i3-ratiosplit = callPackage ../applications/window-managers/i3/i3-ratiosplit.nix { };

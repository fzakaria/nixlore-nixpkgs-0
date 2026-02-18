From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/44] i3blocks: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:10 +0000
Message-ID: <491803.patch.501908647752@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/5019086477528bbd90e777c6eb35a916d2ce9300
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/blocks.nix             | 42 -------------------
 pkgs/by-name/i3/i3blocks/package.nix          | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/blocks.nix
 create mode 100644 pkgs/by-name/i3/i3blocks/package.nix

diff --git a/pkgs/applications/window-managers/i3/blocks.nix b/pkgs/applications/window-managers/i3/blocks.nix
deleted file mode 100644
index a9ecb366e11a..000000000000
--- a/pkgs/applications/window-managers/i3/blocks.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  fetchFromGitHub,
-  fetchpatch,
-  lib,
-  stdenv,
-  autoreconfHook,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "i3blocks";
-  version = "1.5";
-
-  src = fetchFromGitHub {
-    owner = "vivien";
-    repo = "i3blocks";
-    rev = "3417602a2d8322bc866861297f535e1ef80b8cb0";
-    sha256 = "0v8mwnm8qzpv6xnqvrk43s4b9iyld4naqzbaxk4ldq1qkhai0wsv";
-  };
-
-  patches = [
-    # XDG_CONFIG_DIRS can contain multiple elements separated by colons, which should be searched in order.
-    (fetchpatch {
-      # https://github.com/vivien/i3blocks/pull/405
-      url = "https://github.com/edef1c/i3blocks/commit/d57b32f9a364aeaf36869efdd54240433c737e57.patch";
-      sha256 = "102xb0ax0hmg82dz2gzfag470dkckzf2yizai0izacvrz0d3ngj1";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  meta = {
-    description = "Flexible scheduler for your i3bar blocks";
-    mainProgram = "i3blocks";
-    homepage = "https://github.com/vivien/i3blocks";
-    license = lib.licenses.gpl3;
-    platforms = with lib.platforms; freebsd ++ linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3blocks/package.nix b/pkgs/by-name/i3/i3blocks/package.nix
new file mode 100644
index 000000000000..a9ecb366e11a
--- /dev/null
+++ b/pkgs/by-name/i3/i3blocks/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  stdenv,
+  autoreconfHook,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "i3blocks";
+  version = "1.5";
+
+  src = fetchFromGitHub {
+    owner = "vivien";
+    repo = "i3blocks";
+    rev = "3417602a2d8322bc866861297f535e1ef80b8cb0";
+    sha256 = "0v8mwnm8qzpv6xnqvrk43s4b9iyld4naqzbaxk4ldq1qkhai0wsv";
+  };
+
+  patches = [
+    # XDG_CONFIG_DIRS can contain multiple elements separated by colons, which should be searched in order.
+    (fetchpatch {
+      # https://github.com/vivien/i3blocks/pull/405
+      url = "https://github.com/edef1c/i3blocks/commit/d57b32f9a364aeaf36869efdd54240433c737e57.patch";
+      sha256 = "102xb0ax0hmg82dz2gzfag470dkckzf2yizai0izacvrz0d3ngj1";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  meta = {
+    description = "Flexible scheduler for your i3bar blocks";
+    mainProgram = "i3blocks";
+    homepage = "https://github.com/vivien/i3blocks";
+    license = lib.licenses.gpl3;
+    platforms = with lib.platforms; freebsd ++ linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eafa9564c838..4fc53566faea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3blocks = callPackage ../applications/window-managers/i3/blocks.nix { };
-
   i3blocks-gaps = callPackage ../applications/window-managers/i3/blocks-gaps.nix { };
 
   i3ipc-glib = callPackage ../applications/window-managers/i3/i3ipc-glib.nix { };

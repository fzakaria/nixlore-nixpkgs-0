From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/44] i3lock-blur: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:16 +0000
Message-ID: <491803.patch.c94c0b142e4a@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/c94c0b142e4a35f9039a9e1e4bb8dcfbe2693be3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/lock-blur.nix          | 41 -------------------
 pkgs/by-name/i3/i3lock-blur/package.nix       | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/lock-blur.nix
 create mode 100644 pkgs/by-name/i3/i3lock-blur/package.nix

diff --git a/pkgs/applications/window-managers/i3/lock-blur.nix b/pkgs/applications/window-managers/i3/lock-blur.nix
deleted file mode 100644
index d0890f0b6a7c..000000000000
--- a/pkgs/applications/window-managers/i3/lock-blur.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  i3lock-color,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libGL,
-}:
-
-i3lock-color.overrideAttrs (oldAttrs: rec {
-  pname = "i3lock-blur";
-  version = "2.10";
-
-  src = fetchFromGitHub {
-    owner = "karulont";
-    repo = "i3lock-blur";
-    rev = version;
-    sha256 = "sha256-rBQHYVD9rurzTEXrgEnOziOP22D2EePC1+EV9Wi2pa0=";
-  };
-
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common toolchain
-    # support: https://github.com/karulont/i3lock-blur/pull/22
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/karulont/i3lock-blur/commit/ec8fe0e7f7d78bf445602ed517efd5c324bb32f7.patch";
-      sha256 = "sha256-0hXUr+ZEB1tpI3xw80/hGzKyeGuna4CQmEvK6t0VBqU=";
-    })
-  ];
-
-  buildInputs = oldAttrs.buildInputs ++ [ libGL ];
-
-  meta = {
-    description = "Improved screenlocker based upon XCB and PAM with background blurring filter";
-    homepage = "https://github.com/karulont/i3lock-blur/";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/i3lock-blur.x86_64-darwin
-  };
-})
diff --git a/pkgs/by-name/i3/i3lock-blur/package.nix b/pkgs/by-name/i3/i3lock-blur/package.nix
new file mode 100644
index 000000000000..d0890f0b6a7c
--- /dev/null
+++ b/pkgs/by-name/i3/i3lock-blur/package.nix
@@ -0,0 +1,41 @@
+{
+  i3lock-color,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  libGL,
+}:
+
+i3lock-color.overrideAttrs (oldAttrs: rec {
+  pname = "i3lock-blur";
+  version = "2.10";
+
+  src = fetchFromGitHub {
+    owner = "karulont";
+    repo = "i3lock-blur";
+    rev = version;
+    sha256 = "sha256-rBQHYVD9rurzTEXrgEnOziOP22D2EePC1+EV9Wi2pa0=";
+  };
+
+  patches = [
+    # Pull patch pending upstream inclusion for -fno-common toolchain
+    # support: https://github.com/karulont/i3lock-blur/pull/22
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/karulont/i3lock-blur/commit/ec8fe0e7f7d78bf445602ed517efd5c324bb32f7.patch";
+      sha256 = "sha256-0hXUr+ZEB1tpI3xw80/hGzKyeGuna4CQmEvK6t0VBqU=";
+    })
+  ];
+
+  buildInputs = oldAttrs.buildInputs ++ [ libGL ];
+
+  meta = {
+    description = "Improved screenlocker based upon XCB and PAM with background blurring filter";
+    homepage = "https://github.com/karulont/i3lock-blur/";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/i3lock-blur.x86_64-darwin
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5d34c499d56..4c8c3200e689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3lock-blur = callPackage ../applications/window-managers/i3/lock-blur.nix { };
-
   i3lock-color = callPackage ../applications/window-managers/i3/lock-color.nix { };
 
   i3lock-fancy = callPackage ../applications/window-managers/i3/lock-fancy.nix { };

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] i3-auto-layout: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:53 +0000
Message-ID: <491803.patch.c01feef67199@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/c01feef67199c9363f449892cce948f5c9177460
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/auto-layout.nix        | 34 -------------------
 pkgs/by-name/i3/i3-auto-layout/package.nix    | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/auto-layout.nix
 create mode 100644 pkgs/by-name/i3/i3-auto-layout/package.nix

diff --git a/pkgs/applications/window-managers/i3/auto-layout.nix b/pkgs/applications/window-managers/i3/auto-layout.nix
deleted file mode 100644
index 79fa99d77037..000000000000
--- a/pkgs/applications/window-managers/i3/auto-layout.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "i3-auto-layout";
-  version = "unstable-2022-05-29";
-
-  src = fetchFromGitHub {
-    owner = "chmln";
-    repo = "i3-auto-layout";
-    rev = "9e41eb3891991c35b7d35c9558e788899519a983";
-    sha256 = "sha256-gpVYVyh+2y4Tttvw1SuCf7mx/nxR330Ob2R4UmHZSJs=";
-  };
-
-  cargoHash = "sha256-oKpcYhD9QNW+8gFVybDEnz58cZ+2Bf4bwYuflXiJ1jc=";
-
-  # Currently no tests are implemented, so we avoid building the package twice
-  doCheck = false;
-
-  meta = {
-    description = "Automatic, optimal tiling for i3wm";
-    mainProgram = "i3-auto-layout";
-    homepage = "https://github.com/chmln/i3-auto-layout";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      mephistophiles
-      perstark
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3-auto-layout/package.nix b/pkgs/by-name/i3/i3-auto-layout/package.nix
new file mode 100644
index 000000000000..79fa99d77037
--- /dev/null
+++ b/pkgs/by-name/i3/i3-auto-layout/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "i3-auto-layout";
+  version = "unstable-2022-05-29";
+
+  src = fetchFromGitHub {
+    owner = "chmln";
+    repo = "i3-auto-layout";
+    rev = "9e41eb3891991c35b7d35c9558e788899519a983";
+    sha256 = "sha256-gpVYVyh+2y4Tttvw1SuCf7mx/nxR330Ob2R4UmHZSJs=";
+  };
+
+  cargoHash = "sha256-oKpcYhD9QNW+8gFVybDEnz58cZ+2Bf4bwYuflXiJ1jc=";
+
+  # Currently no tests are implemented, so we avoid building the package twice
+  doCheck = false;
+
+  meta = {
+    description = "Automatic, optimal tiling for i3wm";
+    mainProgram = "i3-auto-layout";
+    homepage = "https://github.com/chmln/i3-auto-layout";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mephistophiles
+      perstark
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60589db564c5..35c9f2d61070 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-auto-layout = callPackage ../applications/window-managers/i3/auto-layout.nix { };
-
   i3-rounded = callPackage ../applications/window-managers/i3/rounded.nix { };
 
   i3-balance-workspace =

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/44] i3-cycle-focus: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:03 +0000
Message-ID: <491803.patch.a172736a2e34@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/a172736a2e34c5550d0d651dde071e2b5d804892
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/cycle-focus.nix        | 28 -------------------
 pkgs/by-name/i3/i3-cycle-focus/package.nix    | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/cycle-focus.nix
 create mode 100644 pkgs/by-name/i3/i3-cycle-focus/package.nix

diff --git a/pkgs/applications/window-managers/i3/cycle-focus.nix b/pkgs/applications/window-managers/i3/cycle-focus.nix
deleted file mode 100644
index 8cbd41ceb1d1..000000000000
--- a/pkgs/applications/window-managers/i3/cycle-focus.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "i3-cycle-focus";
-  version = "unstable-2021-09-27";
-
-  src = fetchFromGitHub {
-    owner = "TheDoctor314";
-    repo = "i3-cycle-focus";
-    rev = "d94f22e4b8502de4ed846a211fa0c8418b3e3e89";
-    hash = "sha256-caZKvxOqoYgPs+Zjltj8K0/ospjkLnA4kh0rsTjeU3Y=";
-  };
-
-  cargoHash = "sha256-6d3a9iaXKakbs7g/649nO39bh4Ka8jcBI/yJImTqoZs=";
-
-  meta = {
-    description = "Simple tool to cyclically switch between the windows on the active workspace";
-    mainProgram = "i3-cycle-focus";
-    homepage = "https://github.com/TheDoctor314/i3-cycle-focus";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/i3/i3-cycle-focus/package.nix b/pkgs/by-name/i3/i3-cycle-focus/package.nix
new file mode 100644
index 000000000000..8cbd41ceb1d1
--- /dev/null
+++ b/pkgs/by-name/i3/i3-cycle-focus/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "i3-cycle-focus";
+  version = "unstable-2021-09-27";
+
+  src = fetchFromGitHub {
+    owner = "TheDoctor314";
+    repo = "i3-cycle-focus";
+    rev = "d94f22e4b8502de4ed846a211fa0c8418b3e3e89";
+    hash = "sha256-caZKvxOqoYgPs+Zjltj8K0/ospjkLnA4kh0rsTjeU3Y=";
+  };
+
+  cargoHash = "sha256-6d3a9iaXKakbs7g/649nO39bh4Ka8jcBI/yJImTqoZs=";
+
+  meta = {
+    description = "Simple tool to cyclically switch between the windows on the active workspace";
+    mainProgram = "i3-cycle-focus";
+    homepage = "https://github.com/TheDoctor314/i3-cycle-focus";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ff9a7f5da8f..90e5728bc10d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-cycle-focus = callPackage ../applications/window-managers/i3/cycle-focus.nix { };
-
   i3-easyfocus = callPackage ../applications/window-managers/i3/easyfocus.nix { };
 
   i3-layout-manager = callPackage ../applications/window-managers/i3/layout-manager.nix { };

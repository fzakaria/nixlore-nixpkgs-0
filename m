From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] kiwix-tools: move to by-name
Date: Sat, 31 Jan 2026 21:26:45 +0000
Message-ID: <485734.patch.2e1ebd17be45@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/2e1ebd17be45ca4f514d9f8342a4e4fde481379a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kiwix/tools.nix  | 47 -------------------------
 pkgs/by-name/ki/kiwix-tools/package.nix | 47 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/misc/kiwix/tools.nix
 create mode 100644 pkgs/by-name/ki/kiwix-tools/package.nix

diff --git a/pkgs/applications/misc/kiwix/tools.nix b/pkgs/applications/misc/kiwix/tools.nix
deleted file mode 100644
index 9b384f0a8e1f..000000000000
--- a/pkgs/applications/misc/kiwix/tools.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  docopt_cpp,
-  fetchFromGitHub,
-  gitUpdater,
-  icu,
-  libkiwix,
-  meson,
-  ninja,
-  pkg-config,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kiwix-tools";
-  version = "3.7.0-unstable-2024-12-21";
-
-  src = fetchFromGitHub {
-    owner = "kiwix";
-    repo = "kiwix-tools";
-    rev = "43b00419dd3f33eb644e1d83c2e802fc200b2de7";
-    hash = "sha256-Rctb6ZPTXjgSrLRB5VK4CEqYHuEPB7a+SQaNi47cxv0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    docopt_cpp
-    icu
-    libkiwix
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Command line Kiwix tools";
-    homepage = "https://kiwix.org";
-    changelog = "https://github.com/kiwix/kiwix-tools/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ colinsane ];
-  };
-})
diff --git a/pkgs/by-name/ki/kiwix-tools/package.nix b/pkgs/by-name/ki/kiwix-tools/package.nix
new file mode 100644
index 000000000000..9b384f0a8e1f
--- /dev/null
+++ b/pkgs/by-name/ki/kiwix-tools/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  docopt_cpp,
+  fetchFromGitHub,
+  gitUpdater,
+  icu,
+  libkiwix,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kiwix-tools";
+  version = "3.7.0-unstable-2024-12-21";
+
+  src = fetchFromGitHub {
+    owner = "kiwix";
+    repo = "kiwix-tools";
+    rev = "43b00419dd3f33eb644e1d83c2e802fc200b2de7";
+    hash = "sha256-Rctb6ZPTXjgSrLRB5VK4CEqYHuEPB7a+SQaNi47cxv0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    docopt_cpp
+    icu
+    libkiwix
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Command line Kiwix tools";
+    homepage = "https://kiwix.org";
+    changelog = "https://github.com/kiwix/kiwix-tools/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ colinsane ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9afcb53fceb..c427377f8b1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10291,8 +10291,6 @@ with pkgs;
 
   kiwix = qt6Packages.callPackage ../applications/misc/kiwix { };
 
-  kiwix-tools = callPackage ../applications/misc/kiwix/tools.nix { };
-
   klayout = libsForQt5.callPackage ../applications/misc/klayout { };
 
   kotatogram-desktop =

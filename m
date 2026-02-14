From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] playbar2: move to by-name/
Date: Sat, 14 Feb 2026 06:59:46 +0000
Message-ID: <490317.patch.73c604810407@nixpkgs.nixlore.dev>
In-Reply-To: <490317@nixpkgs.nixlore.dev>
References: <490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490317/commits/73c604810407e7e3cccb54c0df7116ba866d5576
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/playbar2/default.nix | 46 --------------------
 pkgs/by-name/pl/playbar2/package.nix         | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 44 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/audio/playbar2/default.nix
 create mode 100644 pkgs/by-name/pl/playbar2/package.nix

diff --git a/pkgs/applications/audio/playbar2/default.nix b/pkgs/applications/audio/playbar2/default.nix
deleted file mode 100644
index 3dc5ada3ef2f..000000000000
--- a/pkgs/applications/audio/playbar2/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  extra-cmake-modules,
-  plasma-framework,
-  kwindowsystem,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "playbar2";
-  version = "2.5";
-
-  src = fetchFromGitHub {
-    owner = "jsmitar";
-    repo = "PlayBar2";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0iv2m4flgaz2r0k7f6l0ca8p6cw8j8j2gin1gci2pg3l5g5khbch";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    plasma-framework
-    kwindowsystem
-  ];
-
-  dontWrapQtApps = true;
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = {
-    description = "Mpris2 Client for Plasma5";
-    homepage = "https://github.com/jsmitar/PlayBar2";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pjones ];
-  };
-})
diff --git a/pkgs/by-name/pl/playbar2/package.nix b/pkgs/by-name/pl/playbar2/package.nix
new file mode 100644
index 000000000000..c878dd67a748
--- /dev/null
+++ b/pkgs/by-name/pl/playbar2/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  libsForQt5,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "playbar2";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "jsmitar";
+    repo = "PlayBar2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kC04yyt0vCsie8HGJySSiDNzkWKAGncmyOKrRx2pYkc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.extra-cmake-modules
+  ];
+
+  buildInputs = [
+    libsForQt5.plasma-framework
+    libsForQt5.kwindowsystem
+  ];
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Mpris2 Client for Plasma5";
+    homepage = "https://github.com/jsmitar/PlayBar2";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pjones ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc5cdfda2913..20c08ad95bae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3274,8 +3274,6 @@ with pkgs;
 
   platformio = if stdenv.hostPlatform.isLinux then platformio-chrootenv else platformio-core;
 
-  playbar2 = libsForQt5.callPackage ../applications/audio/playbar2 { };
-
   playwright = playwright-driver;
   playwright-driver = (callPackage ../development/web/playwright/driver.nix { }).playwright-core;
   playwright-test = (callPackage ../development/web/playwright/driver.nix { }).playwright-test;

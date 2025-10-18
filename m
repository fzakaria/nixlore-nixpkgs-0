From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] noson: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:50 +0000
Message-ID: <453254.patch.279844bb6eda@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/279844bb6eda14e1a295b329b1e53ba295f861ce
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/noson/default.nix | 60 -----------------------
 pkgs/by-name/no/noson/package.nix         | 56 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 56 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/audio/noson/default.nix
 create mode 100644 pkgs/by-name/no/noson/package.nix

diff --git a/pkgs/applications/audio/noson/default.nix b/pkgs/applications/audio/noson/default.nix
deleted file mode 100644
index 5524638023c3..000000000000
--- a/pkgs/applications/audio/noson/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  flac,
-  libpulseaudio,
-  qtbase,
-  qtgraphicaleffects,
-  qtquickcontrols2,
-  qtwayland,
-  wrapQtAppsHook,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "noson";
-  version = "5.6.13";
-
-  src = fetchFromGitHub {
-    owner = "janbar";
-    repo = "noson-app";
-    rev = finalAttrs.version;
-    hash = "sha256-XJBkPhyDPeyVrcY5Q5W9LtESuVxcbcQ8JoyOzKg+0NU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    flac
-    libpulseaudio
-    qtbase
-    qtgraphicaleffects
-    qtquickcontrols2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-  ];
-
-  # wrapQtAppsHook doesn't automatically find noson-gui
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    wrapProgram "$out/bin/noson-app" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}
-    wrapQtApp "$out/lib/noson/noson-gui"
-  '';
-
-  meta = with lib; {
-    description = "SONOS controller for Linux (and macOS)";
-    homepage = "https://janbar.github.io/noson-app/";
-    mainProgram = "noson-app";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = [ licenses.gpl3Only ];
-    maintainers = with maintainers; [ callahad ];
-  };
-})
diff --git a/pkgs/by-name/no/noson/package.nix b/pkgs/by-name/no/noson/package.nix
new file mode 100644
index 000000000000..40f0228dfd96
--- /dev/null
+++ b/pkgs/by-name/no/noson/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  flac,
+  libpulseaudio,
+  libsForQt5,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noson";
+  version = "5.6.13";
+
+  src = fetchFromGitHub {
+    owner = "janbar";
+    repo = "noson-app";
+    tag = finalAttrs.version;
+    hash = "sha256-XJBkPhyDPeyVrcY5Q5W9LtESuVxcbcQ8JoyOzKg+0NU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    flac
+    libpulseaudio
+    libsForQt5.qtbase
+    libsForQt5.qtgraphicaleffects
+    libsForQt5.qtquickcontrols2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libsForQt5.qtwayland
+  ];
+
+  # wrapQtAppsHook doesn't automatically find noson-gui
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    wrapProgram "$out/bin/noson-app" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}
+    wrapQtApp "$out/lib/noson/noson-gui"
+  '';
+
+  meta = {
+    description = "SONOS controller for Linux (and macOS)";
+    homepage = "https://janbar.github.io/noson-app/";
+    mainProgram = "noson-app";
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ callahad ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1789e640bd5..c5e06085ea7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11403,8 +11403,6 @@ with pkgs;
 
   mt32emu-qt = libsForQt5.callPackage ../applications/audio/munt/mt32emu-qt.nix { };
 
-  noson = libsForQt5.callPackage ../applications/audio/noson { };
-
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
   pinboard = with python3Packages; toPythonApplication pinboard;

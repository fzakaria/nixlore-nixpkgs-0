From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] miniaudicle: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:44 +0000
Message-ID: <453254.patch.87c1b32e1fe6@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/87c1b32e1fe6d4f319fc117466e3a65bf1b0a287
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/miniaudicle/default.nix             | 66 -------------------
 pkgs/by-name/mi/miniaudicle/package.nix       | 64 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/applications/audio/miniaudicle/default.nix
 create mode 100644 pkgs/by-name/mi/miniaudicle/package.nix

diff --git a/pkgs/applications/audio/miniaudicle/default.nix b/pkgs/applications/audio/miniaudicle/default.nix
deleted file mode 100644
index b7bdd19a4fcb..000000000000
--- a/pkgs/applications/audio/miniaudicle/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  wrapQtAppsHook,
-  qt6Packages,
-  bison,
-  flex,
-  which,
-  alsa-lib,
-  libsndfile,
-  libpulseaudio,
-  libjack2,
-  audioBackend ? "pulse", # "pulse", "alsa", or "jack"
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "miniaudicle";
-  version = "1.5.4.2";
-
-  src = fetchFromGitHub {
-    owner = "ccrma";
-    repo = "miniAudicle";
-    rev = "chuck-${finalAttrs.version}";
-    hash = "sha256-LYr9Fc4Siqk0BFKHVXfIV2XskJYAN+/0P+nb6FJLsLE=";
-    fetchSubmodules = true;
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/src";
-
-  postPatch = ''
-    echo '#define GIT_REVISION "${finalAttrs.version}-NixOS"' > git-rev.h
-    substituteInPlace miniAudicle.pro \
-      --replace-fail "/usr/local" $out
-  '';
-
-  nativeBuildInputs = [
-    bison
-    flex
-    which
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libsndfile
-    qt6Packages.qscintilla
-  ]
-  ++ lib.optional (audioBackend == "pulse") libpulseaudio
-  ++ lib.optional (audioBackend == "jack") libjack2;
-
-  buildFlags = [ "linux-${audioBackend}" ];
-
-  meta = with lib; {
-    description = "Light-weight integrated development environment for the ChucK digital audio programming language";
-    mainProgram = "miniAudicle";
-    homepage = "https://audicle.cs.princeton.edu/mini/";
-    downloadPage = "https://audicle.cs.princeton.edu/mini/linux/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ fgaz ];
-    platforms = platforms.all;
-    broken = stdenv.hostPlatform.isDarwin; # not attempted
-  };
-})
diff --git a/pkgs/by-name/mi/miniaudicle/package.nix b/pkgs/by-name/mi/miniaudicle/package.nix
new file mode 100644
index 000000000000..66a9035daee5
--- /dev/null
+++ b/pkgs/by-name/mi/miniaudicle/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  flex,
+  which,
+  alsa-lib,
+  libsndfile,
+  libpulseaudio,
+  libjack2,
+  kdePackages,
+  audioBackend ? "pulse", # "pulse", "alsa", or "jack"
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "miniaudicle";
+  version = "1.5.4.2";
+
+  src = fetchFromGitHub {
+    owner = "ccrma";
+    repo = "miniAudicle";
+    tag = "chuck-${finalAttrs.version}";
+    hash = "sha256-LYr9Fc4Siqk0BFKHVXfIV2XskJYAN+/0P+nb6FJLsLE=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  postPatch = ''
+    echo '#define GIT_REVISION "${finalAttrs.version}-NixOS"' > git-rev.h
+    substituteInPlace miniAudicle.pro \
+      --replace-fail "/usr/local" $out
+  '';
+
+  nativeBuildInputs = [
+    bison
+    flex
+    which
+    kdePackages.qmake
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    libsndfile
+    kdePackages.qscintilla
+  ]
+  ++ lib.optional (audioBackend == "pulse") libpulseaudio
+  ++ lib.optional (audioBackend == "jack") libjack2;
+
+  buildFlags = [ "linux-${audioBackend}" ];
+
+  meta = {
+    description = "Light-weight integrated development environment for the ChucK digital audio programming language";
+    mainProgram = "miniAudicle";
+    homepage = "https://audicle.cs.princeton.edu/mini/";
+    downloadPage = "https://audicle.cs.princeton.edu/mini/linux/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+    broken = stdenv.hostPlatform.isDarwin; # not attempted
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90c530ac7a5d..ba55e026a1b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11836,8 +11836,6 @@ with pkgs;
 
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
 
-  miniaudicle = qt6Packages.callPackage ../applications/audio/miniaudicle { };
-
   minitube = libsForQt5.callPackage ../applications/video/minitube { };
 
   mixxx = qt6Packages.callPackage ../applications/audio/mixxx { };

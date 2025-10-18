From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] samplebrain: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:59 +0000
Message-ID: <453254.patch.c11d586ace0c@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/c11d586ace0c69b36f1468b39861a655df7e93de
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/samplebrain/default.nix             | 73 -------------------
 pkgs/by-name/sa/samplebrain/package.nix       | 71 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 71 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/audio/samplebrain/default.nix
 create mode 100644 pkgs/by-name/sa/samplebrain/package.nix

diff --git a/pkgs/applications/audio/samplebrain/default.nix b/pkgs/applications/audio/samplebrain/default.nix
deleted file mode 100644
index 33c46aca0f85..000000000000
--- a/pkgs/applications/audio/samplebrain/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  fftw,
-  liblo,
-  libsndfile,
-  makeDesktopItem,
-  portaudio,
-  qmake,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "samplebrain";
-  version = "0.18.5";
-
-  src = fetchFromGitLab {
-    owner = "then-try-this";
-    repo = "samplebrain";
-    rev = "v${version}_release";
-    hash = "sha256-/pMHmwly5Dar7w/ZawvR3cWQHw385GQv/Wsl1E2w5p4=";
-  };
-
-  patches = [
-    # Fixes build with recent liblo, see https://gitlab.com/then-try-this/samplebrain/-/merge_requests/16
-    (fetchpatch {
-      url = "https://gitlab.com/then-try-this/samplebrain/-/commit/032fd7c03931d1ca2d5c3d5e29901569aa2b2a86.patch";
-      hash = "sha256-aaZJh/vx8fOqrJTuFzQ9+1mXvDQQXLy1k/2SwkMkVk4=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    fftw
-    liblo
-    libsndfile
-    portaudio
-    qtbase
-  ];
-
-  desktopItem = makeDesktopItem {
-    type = "Application";
-    desktopName = pname;
-    name = pname;
-    comment = "A sample masher designed by Aphex Twin";
-    exec = pname;
-    icon = pname;
-    categories = [ "Audio" ];
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp samplebrain $out/bin
-    install -m 444 -D desktop/samplebrain.svg $out/share/icons/hicolor/scalable/apps/samplebrain.svg
-  '';
-
-  meta = {
-    description = "Custom sample mashing app";
-    mainProgram = "samplebrain";
-    homepage = "https://thentrythis.org/projects/samplebrain";
-    changelog = "https://gitlab.com/then-try-this/samplebrain/-/releases/v${version}_release";
-    maintainers = with lib.maintainers; [ mitchmindtree ];
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/sa/samplebrain/package.nix b/pkgs/by-name/sa/samplebrain/package.nix
new file mode 100644
index 000000000000..33a1313bb545
--- /dev/null
+++ b/pkgs/by-name/sa/samplebrain/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  fftw,
+  liblo,
+  libsndfile,
+  makeDesktopItem,
+  portaudio,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "samplebrain";
+  version = "0.18.5";
+
+  src = fetchFromGitLab {
+    owner = "then-try-this";
+    repo = "samplebrain";
+    tag = "v${finalAttrs.version}_release";
+    hash = "sha256-/pMHmwly5Dar7w/ZawvR3cWQHw385GQv/Wsl1E2w5p4=";
+  };
+
+  patches = [
+    # Fixes build with recent liblo, see https://gitlab.com/then-try-this/samplebrain/-/merge_requests/16
+    (fetchpatch {
+      url = "https://gitlab.com/then-try-this/samplebrain/-/commit/032fd7c03931d1ca2d5c3d5e29901569aa2b2a86.patch";
+      hash = "sha256-aaZJh/vx8fOqrJTuFzQ9+1mXvDQQXLy1k/2SwkMkVk4=";
+    })
+  ];
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    fftw
+    liblo
+    libsndfile
+    portaudio
+    libsForQt5.qtbase
+  ];
+
+  desktopItem = makeDesktopItem {
+    type = "Application";
+    desktopName = "samplebrain";
+    name = "samplebrain";
+    comment = "A sample masher designed by Aphex Twin";
+    exec = "samplebrain";
+    icon = "samplebrain";
+    categories = [ "Audio" ];
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp samplebrain $out/bin
+    install -m 444 -D desktop/samplebrain.svg $out/share/icons/hicolor/scalable/apps/samplebrain.svg
+  '';
+
+  meta = {
+    description = "Custom sample mashing app";
+    mainProgram = "samplebrain";
+    homepage = "https://thentrythis.org/projects/samplebrain";
+    changelog = "https://gitlab.com/then-try-this/samplebrain/-/releases/v${finalAttrs.version}_release";
+    maintainers = with lib.maintainers; [ mitchmindtree ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e17dbe4f5c9e..42f24d365aa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6034,8 +6034,6 @@ with pkgs;
   rubyPackages_3_4 = recurseIntoAttrs ruby_3_4.gems;
   rubyPackages_3_5 = recurseIntoAttrs ruby_3_5.gems;
 
-  samplebrain = libsForQt5.callPackage ../applications/audio/samplebrain { };
-
   inherit (callPackages ../applications/networking/cluster/spark { })
     spark_3_5
     spark_3_4

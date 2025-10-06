From: "henrispriet" <henri.spriet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onthespot: drop
Date: Mon, 06 Oct 2025 10:03:14 +0000
Message-ID: <449077.patch.94b3ef4a9d13@nixpkgs.nixlore.dev>
In-Reply-To: <449077@nixpkgs.nixlore.dev>
References: <449077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449077/commits/94b3ef4a9d132e0f4386f5e9e0fb15ea213029f0
X-GitHub-Login: henrispriet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onthespot/package.nix | 86 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 86 deletions(-)
 delete mode 100644 pkgs/by-name/on/onthespot/package.nix

diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
deleted file mode 100644
index 428bcad8eed1..000000000000
--- a/pkgs/by-name/on/onthespot/package.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  copyDesktopItems,
-  fetchFromGitHub,
-  makeDesktopItem,
-  python3,
-  libsForQt5,
-  ffmpeg,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "onthespot";
-  version = "0.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "casualsnek";
-    repo = "onthespot";
-    tag = "v${version}";
-    hash = "sha256-VaJBNsT7uNOGY43GnzhUqDQNiPoFZcc2UaIfOKgkufg=";
-  };
-
-  pythonRemoveDeps = [
-    "PyQt5-Qt5"
-    "PyQt5-stubs"
-    # Doesn't seem to be used in the sources and causes
-    # build issues
-    "PyOgg"
-  ];
-
-  pythonRelaxDeps = true;
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  dependencies = with python3.pkgs; [
-    async-timeout
-    charset-normalizer
-    defusedxml
-    ffmpeg
-    librespot
-    music-tag
-    packaging
-    pillow
-    protobuf
-    pyqt5
-    pyqt5-sip
-    pyxdg
-    requests
-    setuptools
-    show-in-file-manager
-    urllib3
-    zeroconf
-  ];
-
-  postInstall = ''
-    install -Dm444 $src/src/onthespot/resources/icon.png $out/share/icons/hicolor/256x256/apps/onthespot.png
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Onthespot";
-      exec = "onthespot_gui";
-      icon = "onthespot";
-      desktopName = "Onthespot";
-      comment = meta.description;
-      categories = [ "Audio" ];
-    })
-  ];
-
-  meta = {
-    description = "QT based Spotify music downloader written in Python";
-    homepage = "https://github.com/casualsnek/onthespot";
-    changelog = "https://github.com/casualsnek/onthespot/releases/tag/v${version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ onny ];
-    platforms = lib.platforms.linux;
-    mainProgram = "onthespot_gui";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0215f09b1f09..a25a75d4c6c7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1932,6 +1932,7 @@ mapAliases {
   oil = lib.warnOnInstantiate "Oil has been replaced with the faster native C++ version and renamed to 'oils-for-unix'. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" oils-for-unix; # Added 2024-10-22
   oneDNN_2 = throw "oneDNN_2 has been removed as it was only used by rocmPackages.migraphx"; # added 2025-07-18
   onevpl-intel-gpu = lib.warnOnInstantiate "onevpl-intel-gpu has been renamed to vpl-gpu-rt" vpl-gpu-rt; # Added 2024-06-04
+  onthespot = throw "onethespot has been removed due to lack of upstream maintenance"; # Added 2025-09-26
   openai-triton-llvm = triton-llvm; # added 2024-07-18
   openai-whisper-cpp = whisper-cpp; # Added 2024-12-13
   openbabel2 = throw "openbabel2 has been removed, as it was unused and unmaintained upstream; please use openbabel"; # Added 2025-09-17

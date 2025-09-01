From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mkchromecast: move to by-name, modernize
Date: Mon, 01 Sep 2025 23:55:03 +0000
Message-ID: <439377.patch.ab33a8b6cb24@nixpkgs.nixlore.dev>
In-Reply-To: <439377@nixpkgs.nixlore.dev>
References: <439377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439377/commits/ab33a8b6cb243294f82bcc0c2e95072a70bfc242
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mkchromecast/default.nix       |  99 --------------
 pkgs/by-name/mk/mkchromecast/package.nix      | 122 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 122 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/applications/networking/mkchromecast/default.nix
 create mode 100644 pkgs/by-name/mk/mkchromecast/package.nix

diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
deleted file mode 100644
index dec636d0bf85..000000000000
--- a/pkgs/applications/networking/mkchromecast/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3Packages,
-  sox,
-  flac,
-  lame,
-  wrapQtAppsHook,
-  ffmpeg,
-  vorbis-tools,
-  pulseaudio,
-  nodejs,
-  youtube-dl,
-  opusTools,
-  gst_all_1,
-  enableSonos ? true,
-  qtwayland,
-}:
-let
-  packages = [
-    vorbis-tools
-    sox
-    flac
-    lame
-    opusTools
-    gst_all_1.gstreamer
-    nodejs
-    ffmpeg
-    youtube-dl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pulseaudio ];
-
-in
-python3Packages.buildPythonApplication {
-  pname = "mkchromecast-unstable";
-  version = "2022-10-31";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "muammar";
-    repo = "mkchromecast";
-    rev = "0de9fd78c4122dec4f184aeae2564790b45fe6dc";
-    sha256 = "sha256-dxsIcBPrZaXlsfzOEXhYj2qoK5LRducJG2ggMrMMl9Y=";
-  };
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux qtwayland;
-  propagatedBuildInputs =
-    with python3Packages;
-    (
-      [
-        pychromecast
-        psutil
-        mutagen
-        flask
-        netifaces
-        requests
-        pyqt5
-      ]
-      ++ lib.optionals enableSonos [ soco ]
-    );
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'platform.system() == "Darwin"' 'False' \
-      --replace 'platform.system() == "Linux"' 'True'
-  '';
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-
-  # Relies on an old version (0.7.7) of PyChromecast unavailable in Nixpkgs.
-  # Is also I/O bound and impure, testing an actual device, so we disable.
-  doCheck = false;
-
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath packages}"
-  ];
-
-  postInstall = ''
-    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/video.py \
-      --replace '/usr/share/mkchromecast/nodejs/' '${placeholder "out"}/share/mkchromecast/nodejs/'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install -Dm 755 -t $out/bin bin/audiodevice
-    substituteInPlace $out/${python3Packages.python.sitePackages}/mkchromecast/audio_devices.py \
-      --replace './bin/audiodevice' '${placeholder "out"}/bin/audiodevice'
-  '';
-
-  meta = with lib; {
-    homepage = "https://mkchromecast.com/";
-    description = "Cast macOS and Linux Audio/Video to your Google Cast and Sonos Devices";
-    license = licenses.mit;
-    maintainers = with maintainers; [ shou ];
-    mainProgram = "mkchromecast";
-  };
-}
diff --git a/pkgs/by-name/mk/mkchromecast/package.nix b/pkgs/by-name/mk/mkchromecast/package.nix
new file mode 100644
index 000000000000..9001d3207db8
--- /dev/null
+++ b/pkgs/by-name/mk/mkchromecast/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  libsForQt5,
+  installShellFiles,
+  sox,
+  flac,
+  lame,
+  ffmpeg,
+  vorbis-tools,
+  pulseaudio,
+  nodejs,
+  yt-dlp,
+  opusTools,
+  gst_all_1,
+  unstableGitUpdater,
+  enableFfmpeg ? true,
+  enablePyqt ? true,
+  enableYtdl ? true,
+  enableSonos ? true,
+}:
+python3Packages.buildPythonApplication {
+  pname = "mkchromecast-unstable";
+  version = "2022-10-31";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "muammar";
+    repo = "mkchromecast";
+    rev = "0de9fd78c4122dec4f184aeae2564790b45fe6dc";
+    hash = "sha256-dxsIcBPrZaXlsfzOEXhYj2qoK5LRducJG2ggMrMMl9Y=";
+  };
+
+  # Patch up the different paths to icons and stuff that are installed
+  # with the derivation.
+  postPatch = ''
+    substituteInPlace mkchromecast.desktop \
+      --replace-fail "/usr/bin/mkchromecast" "$out/bin/mkchromecast" \
+      --replace-fail "/usr/share/pixmaps/mkchromecast.xpm" "$out/share/pixmaps/mkchromecast.xpm"
+
+    substituteInPlace mkchromecast/audio_devices.py \
+      --replace-fail "./bin/audiodevice" "$out/bin/audiodevice"
+
+    substituteInPlace mkchromecast/video.py \
+      --replace-fail "/usr/share/mkchromecast/nodejs/" "$out/share/mkchromecast/nodejs/"
+
+    substituteInPlace mkchromecast/systray.py \
+      --replace-fail '"images' "\"$out/share/mkchromecast/images"
+
+    substituteInPlace mkchromecast/node.py \
+      --replace-fail '"images' "\"$out/share/mkchromecast/images"
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsForQt5.qtwayland ];
+
+  dependencies = [
+    python3Packages.pychromecast
+    python3Packages.psutil
+    python3Packages.mutagen
+    python3Packages.flask
+    python3Packages.netifaces
+    python3Packages.requests
+  ]
+  ++ lib.optionals enablePyqt [ python3Packages.pyqt5 ]
+  ++ lib.optionals enableSonos [ python3Packages.soco ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  # Relies on an old version (0.7.7) of PyChromecast unavailable in Nixpkgs.
+  # Is also I/O bound and impure, testing an actual device, so we disable.
+  doCheck = false;
+
+  makeWrapperArgs =
+    let
+      path = [
+        vorbis-tools
+        sox
+        flac
+        lame
+        opusTools
+        gst_all_1.gstreamer
+        nodejs
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ pulseaudio ]
+      ++ lib.optionals enableFfmpeg [ ffmpeg ]
+      ++ lib.optionals enableYtdl [ yt-dlp ];
+    in
+    [
+      "--prefix PATH : ${lib.makeBinPath path}"
+    ];
+
+  postInstall = ''
+    installManPage mkchromecast.1
+
+    install -Dm644 mkchromecast.desktop -t "$out/share/applications/"
+    install -Dm644 "images/mkchromecast.xpm" -t "$out/share/pixmaps/"
+
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install -Dm 755 -t "$out/bin" "bin/audiodevice"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://mkchromecast.com/";
+    description = "Cast macOS and Linux Audio/Video to your Google Cast and Sonos Devices";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      shou
+      RossSmyth
+    ];
+    mainProgram = "mkchromecast";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0907b9121b65..f09d61deddd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9886,8 +9886,6 @@ with pkgs;
   # https://github.com/minio/minio/releases/tag/RELEASE.2022-10-29T06-21-33Z
   minio_legacy_fs = callPackage ../servers/minio/legacy_fs.nix { };
 
-  mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
-
   mtprotoproxy = python3.pkgs.callPackage ../servers/mtprotoproxy { };
 
   moodle = callPackage ../servers/web-apps/moodle { };

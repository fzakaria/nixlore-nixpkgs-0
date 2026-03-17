From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-midi-mg: init at 3.1.4
Date: Tue, 17 Mar 2026 09:42:02 +0000
Message-ID: <500675.patch.9ab68ba450ac@nixpkgs.nixlore.dev>
In-Reply-To: <500675@nixpkgs.nixlore.dev>
References: <500675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500675/commits/9ab68ba450ac533b044a02b6d4db1e305f2342d6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../video/obs-studio/plugins/obs-midi-mg.nix  | 62 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-midi-mg.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 1d6eb5b49f79..e482633abace 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -54,6 +54,8 @@
 
   obs-media-controls = qt6Packages.callPackage ./obs-media-controls { };
 
+  obs-midi-mg = qt6Packages.callPackage ./obs-midi-mg.nix { };
+
   obs-move-transition = callPackage ./obs-move-transition.nix { };
 
   obs-multi-rtmp = qt6Packages.callPackage ./obs-multi-rtmp { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-midi-mg.nix b/pkgs/applications/video/obs-studio/plugins/obs-midi-mg.nix
new file mode 100644
index 000000000000..0f41de379472
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-midi-mg.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  libremidi,
+  pkg-config,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-midi-mg";
+  version = "3.1.4";
+
+  src = fetchFromGitHub {
+    owner = "nhielost";
+    repo = "obs-midi-mg";
+    tag = finalAttrs.version;
+    hash = "sha256-enWqdEUIzGE9QWK8+u6hKIXmORZXhzK0pbYza6R7SFA=";
+  };
+
+  buildInputs = [
+    obs-studio
+    libremidi
+    qtbase
+  ];
+
+  env.QTDIR = qtbase.dev;
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  postUnpack = ''
+    cp -r ${libremidi.src}/* $sourceRoot/deps/libremidi
+    chmod -R +w $sourceRoot/deps/libremidi
+  '';
+
+  postInstall = ''
+    rm -rf "$out/obs-plugins" "$out/data"
+  '';
+
+  cmakeFlags = [
+    # PipeWire support currently disabled in libremidi dependency.
+    # see https://github.com/NixOS/nixpkgs/pull/374469
+    (lib.cmakeBool "LIBREMIDI_NO_PIPEWIRE" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+  ];
+
+  meta = {
+    description = "Allows MIDI devices to interact with OBS Studio";
+    homepage = "https://github.com/nhielost/obs-midi-mg";
+    changelog = "https://github.com/nhielost/obs-midi-mg/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ matthiabeyer ];
+    inherit (obs-studio.meta) platforms;
+  };
+})

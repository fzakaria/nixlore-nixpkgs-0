From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadlmidi: init at 1.6.2.1
Date: Mon, 23 Nov 2026 20:03:44 +0000
Message-ID: <592238.patch.0a958e9fd440@nixpkgs.nixlore.dev>
In-Reply-To: <592238@nixpkgs.nixlore.dev>
References: <592238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592238/commits/0a958e9fd44037d82cf7f86f006792488f56c11c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libadlmidi/package.nix | 102 +++++++++++++++++++++++++
 1 file changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/li/libadlmidi/package.nix

diff --git a/pkgs/by-name/li/libadlmidi/package.nix b/pkgs/by-name/li/libadlmidi/package.nix
new file mode 100644
index 000000000000..b6a50856c1d8
--- /dev/null
+++ b/pkgs/by-name/li/libadlmidi/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  sdl3,
+  alsa-lib,
+  cmake,
+  libvlc,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  testers,
+  versionCheckHook,
+  zita-resampler,
+  withGreyZoneBanks ? false, # See https://github.com/Wohlstand/libADLMIDI/blob/master/fm_banks_new/greyzone/README.txt
+  withHqResampler ? lib.meta.availableOn stdenv.hostPlatform zita-resampler,
+  withTools ? true,
+  withVlcPlugin ? lib.meta.availableOn stdenv.hostPlatform libvlc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libadlmidi";
+  version = "1.6.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Wohlstand";
+    repo = "libADLMIDI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jymcfwgxBIWizrOyesl+ujIRaSq/yxkCFykWTt0EooM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals withTools [ "bin" ]
+  ++ lib.optionals withVlcPlugin [ "vlc" ];
+
+  # fix path for store
+  # test fails otherwise
+  postPatch = ''
+    substituteInPlace libADLMIDI.pc.in \
+      --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+      --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+    substituteInPlace test/wopl-file/wopl_file.cpp \
+      --replace-fail '"fm_banks/wopl_files/lostvik.wopl"' '"fm_banks/wopl_files/Unused/lostvik.wopl"'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ]
+  ++ lib.optionals withVlcPlugin [ pkg-config ];
+
+  buildInputs =
+    lib.optionals withHqResampler [ zita-resampler ]
+    ++ lib.optionals withVlcPlugin [ libvlc ]
+    ++ lib.optionals (withTools && stdenv.hostPlatform.isLinux) [ alsa-lib ]
+    ++ lib.optionals (withTools && stdenv.hostPlatform.isDarwin) [ sdl3 ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "libADLMIDI_SHARED" true)
+    (lib.cmakeBool "libADLMIDI_STATIC" false)
+    (lib.cmakeBool "BUILD_NO_GREY_BANKS" (!withGreyZoneBanks))
+    (lib.cmakeBool "WITH_HQ_RESAMPLER" withHqResampler)
+    (lib.cmakeBool "WITH_MIDIDUMP" withTools)
+    (lib.cmakeBool "WITH_MIDIPLAY" withTools)
+    (lib.cmakeBool "WITH_MUS2MID" withTools)
+    (lib.cmakeBool "WITH_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "WITH_VLC_PLUGIN" withVlcPlugin)
+    (lib.cmakeBool "WITH_XMI2MID" withTools)
+  ]
+  ++ lib.optionals withVlcPlugin [ (lib.cmakeBool "VLC_PLUGIN_NOINSTALL" true) ];
+
+  doCheck = true;
+
+  postInstall = lib.optionalString withVlcPlugin ''
+    moveToOutput lib/vlc-codec "$vlc"
+  '';
+
+  doInstallCheck = withTools;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Software MIDI synthesizer library with OPL3 (YMF262) emulation";
+    homepage = "https://github.com/Wohlstand/libADLMIDI";
+    changelog = "https://github.com/Wohlstand/libADLMIDI/blob/${finalAttrs.src.tag}/README.md#changelog";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.unix;
+    mainProgram = "adlmidiplay";
+    pkgConfigModules = [ "libADLMIDI" ];
+  };
+})

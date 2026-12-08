From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendj: init at 0.9.7
Date: Tue, 08 Dec 2026 19:33:03 +0000
Message-ID: <599547.patch.e0febf607e2d@nixpkgs.nixlore.dev>
In-Reply-To: <599547@nixpkgs.nixlore.dev>
References: <599547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599547/commits/e0febf607e2d618f0bb64911bc9f407b80417543
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie751486225cea14a7e02787d4acc335b6a6a6964
---
 pkgs/by-name/op/opendj/package.nix | 138 +++++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/op/opendj/package.nix

diff --git a/pkgs/by-name/op/opendj/package.nix b/pkgs/by-name/op/opendj/package.nix
new file mode 100644
index 000000000000..d8bbc01ae21a
--- /dev/null
+++ b/pkgs/by-name/op/opendj/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  makeBinaryWrapper,
+  pkg-config,
+  alsa-lib,
+  dbus,
+  fontconfig,
+  libGL,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  openssl,
+  pipewire,
+  sqlcipher,
+  udev,
+  vulkan-loader,
+  wayland,
+  zenity,
+  nix-update-script,
+}:
+let
+  runtimeLibs = [
+    libGL
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    vulkan-loader
+    wayland
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opendj";
+  version = "0.9.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openwave-studio";
+    repo = "opendj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BuIMUOnpaBMRGFMC5dtH0ATTQMVPrzl5236H3QzVq0g=";
+  };
+
+  cargoHash = "sha256-UTk+ef+Q2+j1WPir6yCWPewgurNdTdj90rJNJ/ru4eA=";
+
+  # Nested `cargo build` calls in tests inherit CARGO_BUILD_TARGET from
+  # cargoCheckHook and write to <target>/<triple>/debug instead of <target>/debug.
+  postPatch = ''
+    substituteInPlace \
+      crates/engine/src/plugins.rs \
+      crates/studio-engine/src/engine.rs \
+      crates/plugin-host/tests/clap.rs \
+      crates/plugin-host/tests/vst3.rs \
+      --replace-fail \
+        'std::process::Command::new(cargo)' \
+        'std::process::Command::new(cargo).env_remove("CARGO_BUILD_TARGET")'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    alsa-lib
+    dbus
+    fontconfig
+    libxkbcommon
+    openssl
+    pipewire
+    sqlcipher
+    udev
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "opendj"
+    "-p"
+    "opendj-plugin-host"
+    "-p"
+    "opendj-studio"
+  ];
+
+  # Compiling the generated Slint UI requires about 30GB of RAM.
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  cargoTestFlags = [
+    "--workspace"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/opendj
+    cp -R res/controllers $out/share/opendj/controllers
+
+    install -Dm644 res/linux/70-opendj-hid-controllers.rules -t $out/lib/udev/rules.d
+    install -Dm644 res/linux/app.opendj.openDJ.desktop -t $out/share/applications
+    install -Dm644 res/linux/app.opendj.openDJ.png $out/share/icons/hicolor/512x512/apps/app.opendj.openDJ.png
+    substitute res/linux/app.opendj.openDJ.metainfo.xml app.opendj.openDJ.metainfo.xml \
+      --replace-fail "@VERSION@" "${finalAttrs.version}" \
+      --replace-fail "@DATE@" "$(date -u -d "@$SOURCE_DATE_EPOCH" +%Y-%m-%d)"
+    install -Dm644 app.opendj.openDJ.metainfo.xml -t $out/share/metainfo
+  '';
+
+  postFixup = ''
+    for bin in opendj opendj-studio; do
+      patchelf --add-rpath "${lib.makeLibraryPath runtimeLibs}" "$out/bin/$bin"
+      wrapProgram "$out/bin/$bin" \
+        --suffix PATH : "${lib.makeBinPath [ zenity ]}"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, modern, open-source DJ and mixing software built with Rust";
+    homepage = "https://opendj.app";
+    changelog = "https://github.com/openwave-studio/opendj/releases/tag/v${finalAttrs.src.rev}";
+    # OpenDJ's source code is licensed as GPL-2.0-or-later, but built binaries link Slint,
+    # which is GPL-3.0-only.
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ faukah ];
+    mainProgram = "opendj";
+    platforms = lib.platforms.linux;
+  };
+})

From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anicraft: init at 0.3.0
Date: Thu, 12 Nov 2026 09:31:25 +0000
Message-ID: <587084.patch.2332f8bfe8b1@nixpkgs.nixlore.dev>
In-Reply-To: <587084@nixpkgs.nixlore.dev>
References: <587084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587084/commits/2332f8bfe8b145454cc6723e90dce8c42907ef79
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anicraft/package.nix | 100 +++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/an/anicraft/package.nix

diff --git a/pkgs/by-name/an/anicraft/package.nix b/pkgs/by-name/an/anicraft/package.nix
new file mode 100644
index 000000000000..2185f50f0536
--- /dev/null
+++ b/pkgs/by-name/an/anicraft/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+  vulkan-loader,
+  libxkbcommon,
+  libx11,
+  libxcb,
+  libxcursor,
+  libxi,
+  libxrandr,
+  wayland,
+  dbus,
+  alsa-lib,
+
+  nix-update-script,
+}:
+
+let
+  runtimeDeps = [
+    libxkbcommon
+    libx11
+    libxcb
+    libxcursor
+    libxi
+    libxrandr
+    wayland
+    vulkan-loader
+    dbus
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "anicraft";
+  version = "0.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "storytold";
+    repo = "anicraft";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JhWzrIZqcC3V76BDP7buBBLnT/h+AQFbyY/kmCqYWVo=";
+  };
+
+  cargoHash = "sha256-dDw0+exdRF/7/WZBb9+2mF6Vsc8Zvi+CMwmuQrKcgq0=";
+
+  cargoBuildFlags = [
+    "--package=anicraft"
+  ];
+
+  cargoTestFlags = [
+    "--package=anicraft"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # cpal (feature `sound-output`) links ALSA on Linux — see Cargo.toml.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  # v0.2.1: pseudo-locale coverage tests still list many untranslated controls (upstream).
+  checkFlags = [
+    "--skip=every_control_can_be_used_in_the_pseudo_locale"
+    "--skip=screen_reader_names_are_translated_too"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/linux/ai.storyteller.anicraft.desktop \
+      $out/share/applications/ai.storyteller.anicraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.anicraft.mime.xml \
+      $out/share/mime/packages/ai.storyteller.anicraft.xml
+    mkdir -p $out/share/icons
+    cp -R assets/app-icon/hicolor $out/share/icons/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/anicraft
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "2D vector animation editor with a timeline";
+    homepage = "https://github.com/storytold/AniCraft";
+    changelog = "https://github.com/storytold/anicraft/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.OR [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = with lib.maintainers; [ cleboost ];
+    mainProgram = "anicraft";
+  };
+})

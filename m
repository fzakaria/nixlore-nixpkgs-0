From: "Kirill Samoylenkov" <geekiot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ergohaven-entropy: init at 1.13.151
Date: Sat, 13 Jun 2026 14:48:38 +0000
Message-ID: <531388.patch.782b6dc46fa9@nixpkgs.nixlore.dev>
In-Reply-To: <531388@nixpkgs.nixlore.dev>
References: <531388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531388/commits/782b6dc46fa9518104ad628864ca163a63c7eb8b
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses a fork from geekiot-hub/entropy because upstream (ergohaven/entropy) does not include a Cargo.lock and does not publish version tags, making it impossible to build the package reproducibly with a pinned dependency set.
---
 nixos/modules/programs/ergohaven-entropy.nix  | 33 +++++++
 pkgs/by-name/er/ergohaven-entropy/package.nix | 90 +++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 nixos/modules/programs/ergohaven-entropy.nix
 create mode 100644 pkgs/by-name/er/ergohaven-entropy/package.nix

diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
new file mode 100644
index 000000000000..7fdb1384f1cf
--- /dev/null
+++ b/nixos/modules/programs/ergohaven-entropy.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.programs.entropy;
+in
+{
+  options.programs.entropy = {
+    enable = mkEnableOption "Entropy keyboard configurator";
+
+    enableVialUdevRules = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Install udev rules for Vial-compatible HID device access.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.plugdev = { };
+
+    environment.systemPackages = [ pkgs.entropy ];
+
+    services.udev.packages = optionals cfg.enableVialUdevRules [ pkgs.entropy ];
+  };
+}
diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
new file mode 100644
index 000000000000..e5330b0b7090
--- /dev/null
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  rustPlatform,
+  pkg-config,
+  makeWrapper,
+  hidapi,
+  systemd,
+  libxcb,
+  libxkbcommon,
+  xkeyboard-config,
+  openssl,
+  gtk3,
+  libglvnd,
+  libx11,
+  libXrandr,
+  wayland,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ergohaven-entropy";
+  version = "1.13.151";
+
+  # TODO: switch back to ergohaven/entropy once upstream provides Cargo.lock and tags
+  src = fetchFromGitHub {
+    owner = "geekiot-hub";
+    repo = "entropy";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-axbMUDdUpUePoYxu3dTZ4lGTF4FAo7UP5/VMOD3+fHM=";
+  };
+
+  cargoHash = "sha256-AmmKAy5xFnShJTYYCMMOaCoT3kgoVaZzcOJrHvk+7NA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    hidapi
+    systemd
+    libxcb
+    libxkbcommon
+    openssl
+    gtk3
+    libglvnd
+    libx11
+    libXrandr
+    wayland
+    xkeyboard-config
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  postInstall = ''
+        mkdir -p $out/lib/udev/rules.d
+        cat > $out/lib/udev/rules.d/59-vial.rules << RULES
+    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="plugdev", TAG+="uaccess"
+    RULES
+
+        wrapProgram $out/bin/entropy \
+          --prefix LD_LIBRARY_PATH : ${
+            lib.makeLibraryPath [
+              wayland
+              libglvnd
+              libxkbcommon
+            ]
+          } \
+          --set XKB_CONFIG_ROOT ${xkeyboard-config}/share/X11/xkb
+  '';
+
+  meta = {
+    description = "Modern app for programmable keyboards and input devices";
+    longDescription = ''
+      Entropy is a desktop app with a modern, minimalist, and intuitive
+      interface for configuring programmable input devices running Vial-QMK
+      or Vial-RMK firmware: split keyboards, macropads, trackballs, touchpad
+      modules, and other hardware that exposes keyboard-style firmware
+      features through HID.
+    '';
+    homepage = "https://github.com/ergohaven/entropy";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ geekiot-hub ];
+    mainProgram = "entropy";
+  };
+})

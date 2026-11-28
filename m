From: "Linus Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtinput-portal: init at unstable-2026-10-14
Date: Sat, 28 Nov 2026 16:10:31 +0000
Message-ID: <594620.patch.cca66dd005bd@nixpkgs.nixlore.dev>
In-Reply-To: <594620@nixpkgs.nixlore.dev>
References: <594620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594620/commits/cca66dd005bd553f3f563e99e6968e6835ba706d
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/wayland/virtinput-portal.nix     | 19 +++++++
 pkgs/by-name/vi/virtinput-portal/package.nix  | 54 +++++++++++++++++++
 3 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/wayland/virtinput-portal.nix
 create mode 100644 pkgs/by-name/vi/virtinput-portal/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..37a06be51f6d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1689,6 +1689,7 @@
   ./services/wayland/cage.nix
   ./services/wayland/hypridle.nix
   ./services/wayland/vellum.nix
+  ./services/wayland/virtinput-portal.nix
   ./services/web-apps/actual.nix
   ./services/web-apps/agorakit.nix
   ./services/web-apps/akkoma.nix
diff --git a/nixos/modules/services/wayland/virtinput-portal.nix b/nixos/modules/services/wayland/virtinput-portal.nix
new file mode 100644
index 000000000000..2c19c9c1748f
--- /dev/null
+++ b/nixos/modules/services/wayland/virtinput-portal.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.virtinput-portal;
+in
+{
+  options.services.virtinput-portal = {
+    enable = lib.mkEnableOption "virtinput-portal";
+    package = lib.mkPackageOption pkgs "virtinput-portal" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
+  };
+}
diff --git a/pkgs/by-name/vi/virtinput-portal/package.nix b/pkgs/by-name/vi/virtinput-portal/package.nix
new file mode 100644
index 000000000000..f37b5d2b16ac
--- /dev/null
+++ b/pkgs/by-name/vi/virtinput-portal/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  libei,
+  libxkbcommon,
+  pkg-config,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "virtinput-portal";
+  version = "unstable-2026-10-14";
+  src = fetchFromGitHub {
+    owner = "NailFec";
+    repo = "virtinput-portal";
+    rev = "e672a3f1e3f2c94852fe7fe6f7b2d77a718f9306";
+    hash = "sha256-LsxIxH5x81Lhwjv03uftFAf8P9e73oUqtjAry7iD7S0=";
+  };
+  cargoHash = "sha256-hTGB/cs1cH5EgGdkqIip4H87iFZ16wlAClrmMzYWcFg=";
+
+  buildInputs = [
+    libei
+    libxkbcommon
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  postPatch = ''
+    substituteInPlace data/org.freedesktop.impl.portal.desktop.virtinput.service \
+      --subst-var-by BIN $out/bin/virtinput-portal
+    substituteInPlace data/virtinput-portal.service \
+      --replace-fail "%h/.local" $out
+  '';
+  postInstall = ''
+    mkdir -p $out/share/xdg-desktop-portal/portals
+    mkdir -p $out/lib/systemd/user
+    mkdir -p $out/share/dbus-1/services
+    install -m 644 data/virtinput.portal -t $out/share/xdg-desktop-portal/portals
+    install -m 644 data/virtinput-portal.service -t $out/lib/systemd/user
+    install -m 644 data/org.freedesktop.impl.portal.desktop.virtinput.service -t $out/share/dbus-1/services
+    install -m 644 data/niri-portals.conf -t $out/share/xdg-desktop-portal
+  '';
+
+  meta = {
+    description = "A user-level xdg-desktop-portal backend for RemoteDesktop which injects pointer and keyboard events through the Wayland protocols, enabling you to use KDE Connect on WMs like niri.";
+    homepage = "https://github.com/NailFec/virtinput-portal/tree/main";
+    mainProgram = "virtinput-portal";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.libewa ];
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+})

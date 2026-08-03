From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: init at 0.5.0
Date: Mon, 03 Aug 2026 16:48:51 +0000
Message-ID: <548873.patch.bdd83025bb90@nixpkgs.nixlore.dev>
In-Reply-To: <548873@nixpkgs.nixlore.dev>
References: <548873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548873/commits/bdd83025bb90c669adc5b7e247e37da5c35a6556
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lamco-admin/xdg-desktop-portal-generic

A generic XDG Desktop Portal backend for Wayland compositors.
Targeted at any compositor that implements ext- or wlr- Wayland protocols,
ie. Niri, Jay, COSMIC.

Implements RemoteDesktop, ScreenCast, Clipboard, Settings, Screenshot portal
backends.
---
 .../xd/xdg-desktop-portal-generic/package.nix | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
new file mode 100644
index 000000000000..a2f604b84519
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  pipewire,
+  wayland,
+  libxkbcommon,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xdg-desktop-portal-generic";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "lamco-admin";
+    repo = "xdg-desktop-portal-generic";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Owx4GnsVzu16Md0ARQLwkjFN5bCurhS216nguA95EDg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace data/org.freedesktop.impl.portal.desktop.generic.service \
+      --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
+
+    substituteInPlace data/xdg-desktop-portal-generic.service \
+      --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
+  '';
+
+  cargoHash = "sha256-m/OdKQNX4ufUBIBg5+dZyr46X9ovgKXMLa5AvdbOQ5Q=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    pipewire
+    wayland
+    libxkbcommon
+  ];
+
+  postInstall = ''
+    install -Dm644 data/generic.portal -t $out/share/xdg-desktop-portal/portals
+    install -Dm644 data/org.freedesktop.impl.portal.desktop.generic.service -t $out/share/dbus-1/services
+    install -Dm644 data/xdg-desktop-portal-generic.service -t $out/share/systemd/user
+
+    mkdir -p $out/libexec
+    mv $out/bin/xdg-desktop-portal-generic $out/libexec/
+    rmdir $out/bin
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generic XDG Desktop Portal backend for Wayland compositors";
+    homepage = "https://github.com/lamco-admin/xdg-desktop-portal-generic";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    platforms = lib.platforms.linux;
+  };
+})

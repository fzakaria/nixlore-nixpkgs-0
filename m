From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vibepanel: init
Date: Fri, 15 May 2026 13:45:28 +0000
Message-ID: <520448.patch.2a3c377202e0@nixpkgs.nixlore.dev>
In-Reply-To: <520448@nixpkgs.nixlore.dev>
References: <520448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520448/commits/2a3c377202e084817428a457835ddc5dcb74444e
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vibepanel/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/vi/vibepanel/package.nix

diff --git a/pkgs/by-name/vi/vibepanel/package.nix b/pkgs/by-name/vi/vibepanel/package.nix
new file mode 100644
index 000000000000..2b0c5afa9766
--- /dev/null
+++ b/pkgs/by-name/vi/vibepanel/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  gtk4-layer-shell,
+  libpulseaudio,
+  udev,
+  dbus,
+  wayland,
+  ...
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "vibepanel";
+  version = "0.14.1";
+  rev = "v${finalAttrs.version}";
+  __structuredAttrs = true;
+  srcHash = "sha256-QsYSfNzaAtUTJGuGxikproRgMmmcKO4ZCkyrbruh4Z4=";
+  cargoHash = "sha256-PPwMNvhJCvjoMwCBu0aeONXBNlCecgYUnwm9PnjHI0c=";
+
+  src = fetchFromGitHub {
+    owner = "prankstr";
+    repo = finalAttrs.pname;
+    hash = finalAttrs.srcHash;
+    inherit (finalAttrs) rev;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    gtk4-layer-shell
+    libpulseaudio
+    udev
+    dbus
+    wayland
+  ];
+
+  meta = {
+    description = "A GTK4 panel for Wayland with integrated notifications, OSD, and quick settings";
+    homepage = "https://github.com/prankstr/vibepanel";
+    license = lib.licenses.mit;
+    mainProgram = "vibepanel";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      zaphyra
+    ];
+  };
+})

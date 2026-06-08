From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia-greeter: init at 1.0.0
Date: Mon, 08 Jun 2026 18:38:12 +0000
Message-ID: <529623.patch.92849858f938@nixpkgs.nixlore.dev>
In-Reply-To: <529623@nixpkgs.nixlore.dev>
References: <529623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529623/commits/92849858f938668467d43408335b1c6f4c5e2fe0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noctalia-dev/noctalia-greeter

Assisted-by: nix-init
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 77 ++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/no/noctalia-greeter/package.nix

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
new file mode 100644
index 000000000000..b8468ea63925
--- /dev/null
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+
+  cairo,
+  fontconfig,
+  freetype,
+  glib,
+  gtk4,
+  libGL,
+  librsvg,
+  libwebp,
+  libxkbcommon,
+  pango,
+  wayland,
+  wayland-protocols,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "noctalia-greeter";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "noctalia-dev";
+    repo = "noctalia-greeter";
+    rev = "367ab83dcd9190010f093cfe0e123ba132a75b5a";
+    hash = "sha256-/jQ/lkgjaH5EOTZRXk4YZaFrjrKhq/fzZsU6nm7wPt0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    fontconfig
+    freetype
+    glib
+    gtk4
+    libGL
+    librsvg
+    libwebp
+    libxkbcommon
+    pango
+    wayland
+    wayland-protocols
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "`greetd` greeter for Noctalia";
+    homepage = "https://github.com/noctalia-dev/noctalia-greeter";
+    changelog = "https://github.com/noctalia-dev/noctalia-greeter/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      dtomvan
+      spacedentist
+    ];
+    mainProgram = "noctalia-greeter-session";
+    platforms = lib.platforms.linux;
+  };
+})

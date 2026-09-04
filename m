From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] noctalia-greeter: init at 1.0.0
Date: Fri, 04 Sep 2026 15:39:45 +0000
Message-ID: <559940.patch.3e7976823c85@nixpkgs.nixlore.dev>
In-Reply-To: <559940@nixpkgs.nixlore.dev>
References: <559940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559940/commits/3e7976823c8554fecad15b6d08959af3ebddb85d
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/noctalia-dev/noctalia-greeter

Assisted-by: nix-init
(cherry picked from commit 92849858f938668467d43408335b1c6f4c5e2fe0)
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

From: "jihoo" <jihoop0620@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] shady: init at 0.3.0
Date: Wed, 11 Nov 2026 12:56:10 +0000
Message-ID: <586700.patch.83c1dd8a70ab@nixpkgs.nixlore.dev>
In-Reply-To: <586700@nixpkgs.nixlore.dev>
References: <586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700/commits/83c1dd8a70abb9c2920095b39ff4722965f6debc
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Shady Wayland compositor, its bundled plugins, Tide
configuration, IPC client and login sessions.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sh/shady/package.nix | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/sh/shady/package.nix

diff --git a/pkgs/by-name/sh/shady/package.nix b/pkgs/by-name/sh/shady/package.nix
new file mode 100644
index 000000000000..d25e813574f1
--- /dev/null
+++ b/pkgs/by-name/sh/shady/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wlroots_0_20,
+  wayland,
+  wayland-protocols,
+  wlr-protocols,
+  libxkbcommon,
+  libinput,
+  pixman,
+  libdrm,
+  libGL,
+  lua5_4,
+  cairo,
+  pango,
+  fontconfig,
+  adwaita-icon-theme,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "shady";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "gloaming-dusk";
+    repo = "shady";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a0NKZkHbJmOeHYLWnxdWylCAO9++9w9Qp8tvWX3KR4Y=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+  buildInputs = [
+    wlroots_0_20
+    wayland
+    wayland-protocols
+    wlr-protocols
+    libxkbcommon
+    libinput
+    pixman
+    libdrm
+    libGL
+    lua5_4
+    cairo
+    pango
+    fontconfig
+  ];
+
+  mesonBuildType = "release";
+  mesonFlags = [
+    (lib.mesonBool "installed_data" true)
+    # Provide a fallback cursor theme for systems without one installed.
+    (lib.mesonOption "cursor_path" "${adwaita-icon-theme}/share/icons")
+  ];
+
+  doCheck = true;
+
+  passthru.providedSessions = [
+    "shady"
+    "shady-safe"
+  ];
+
+  meta = {
+    description = "Experimental 3D Wayland compositor";
+    homepage = "https://github.com/gloaming-dusk/shady";
+    changelog = "https://github.com/gloaming-dusk/shady/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ jihoo12 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "shady";
+  };
+})

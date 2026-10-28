From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] hyprland-guiutils: init at 0.2.2
Date: Wed, 28 Oct 2026 11:13:02 +0000
Message-ID: <580006.patch.2484539bf38f@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/2484539bf38f343dbc9dcb5d450be3449ac61f42
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-guiutils/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprland-guiutils/package.nix

diff --git a/pkgs/by-name/hy/hyprland-guiutils/package.nix b/pkgs/by-name/hy/hyprland-guiutils/package.nix
new file mode 100644
index 000000000000..9837affe4efc
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-guiutils/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  gcc16Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  aquamarine,
+  cairo,
+  hyprgraphics,
+  hyprlang,
+  hyprtoolkit,
+  hyprutils,
+  libdrm,
+  libGL,
+  libxkbcommon,
+  pango,
+  pixman,
+  nix-update-script,
+}:
+
+gcc16Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprland-guiutils";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprland-guiutils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ee78BRFi+MrmgHmmW+2dZUEI1R3cssEzza0ar3fsNX8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    aquamarine
+    cairo
+    hyprgraphics
+    hyprlang
+    hyprtoolkit
+    hyprutils
+    libdrm
+    libGL
+    libxkbcommon
+    pango
+    pixman
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Hyprland GUI utilities (successor to hyprland-qtutils)";
+    homepage = "https://github.com/hyprwm/hyprland-guiutils";
+    changelog = "https://github.com/hyprwm/hyprland-guiutils/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = with lib.platforms; linux ++ freebsd;
+  };
+})

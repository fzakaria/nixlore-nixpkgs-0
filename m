From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hyprlauncher: init at 0.1.0
Date: Sat, 18 Oct 2025 16:18:48 +0000
Message-ID: <453264.patch.64fbca78da7d@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264/commits/64fbca78da7ddfaf1bc9722c265070c09c4e94a5
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlauncher/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprlauncher/package.nix

diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
new file mode 100644
index 000000000000..3ca479b381a2
--- /dev/null
+++ b/pkgs/by-name/hy/hyprlauncher/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  gcc15Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  aquamarine,
+  cairo,
+  hyprgraphics,
+  hyprlang,
+  hyprtoolkit,
+  hyprutils,
+  hyprwire,
+  libdrm,
+  libqalculate,
+  libxkbcommon,
+  pixman,
+}:
+
+gcc15Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprlauncher";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprlauncher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6JVor77g1LR/22lZYCArUm/geIXE0aGJZ4DHIlgSOj4=";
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
+    hyprwire
+    libdrm
+    libqalculate
+    libxkbcommon
+    pixman
+  ];
+
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "A multipurpose and versatile launcher / picker for Hyprland";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = with lib.platforms; linux ++ freebsd;
+    mainProgram = "hyprlauncher";
+  };
+})

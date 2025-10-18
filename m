From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hyprwire: init at 0.1.0
Date: Sat, 18 Oct 2025 16:18:46 +0000
Message-ID: <453264.patch.9d5824e6a770@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264/commits/9d5824e6a770a5846713226a8e84ab5fb5cf8997
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwire/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprwire/package.nix

diff --git a/pkgs/by-name/hy/hyprwire/package.nix b/pkgs/by-name/hy/hyprwire/package.nix
new file mode 100644
index 000000000000..2cafdd96a1ec
--- /dev/null
+++ b/pkgs/by-name/hy/hyprwire/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  gcc15Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  hyprutils,
+  libffi,
+  pugixml,
+}:
+
+gcc15Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprwire";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprwire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-84KqFPakU1Pv7axkwbSi1D5XssSHIW8B2xduOUq5Mw4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    pugixml
+    hyprutils
+    libffi
+  ];
+
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "A fast and consistent wire protocol for IPC ";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = with lib.platforms; linux ++ freebsd;
+    mainProgram = "hyprwire";
+  };
+})

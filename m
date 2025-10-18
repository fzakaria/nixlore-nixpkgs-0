From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hyprpwcenter: init at 0.1.0
Date: Sat, 18 Oct 2025 16:18:47 +0000
Message-ID: <453264.patch.1be76d1cf494@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264/commits/1be76d1cf4947535b59ad64434f9c1b66be5ade0
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpwcenter/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprpwcenter/package.nix

diff --git a/pkgs/by-name/hy/hyprpwcenter/package.nix b/pkgs/by-name/hy/hyprpwcenter/package.nix
new file mode 100644
index 000000000000..095cf994f61b
--- /dev/null
+++ b/pkgs/by-name/hy/hyprpwcenter/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  gcc15Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  aquamarine,
+  cairo,
+  hyprgraphics,
+  hyprtoolkit,
+  hyprutils,
+  libdrm,
+  pipewire,
+  pixman,
+}:
+
+gcc15Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprpwcenter";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprpwcenter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/kE3VlkJjpFxjbgdKCFumg/Oxn4n7Z//5atAObpPiRY=";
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
+    hyprtoolkit
+    hyprutils
+    libdrm
+    pipewire
+    pixman
+  ];
+
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "A GUI Pipewire control center";
+    license = lib.licenses.bsd3;
+    teams = [ lib.teams.hyprland ];
+    platforms = with lib.platforms; linux ++ freebsd;
+    mainProgram = "hyprpwcenter";
+  };
+})

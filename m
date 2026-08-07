From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Fri, 07 Aug 2026 06:00:43 +0000
Message-ID: <550095.patch.8180e6bfedb7@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095/commits/8180e6bfedb7b842ecc0c292e3c1da341ee3a666
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-crystools/package.nix             | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix

diff --git a/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
new file mode 100644
index 000000000000..4a440358039b
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  buildComfyUICustomNode,
+  fetchFromGitHub,
+}:
+
+buildComfyUICustomNode (finalAttrs: {
+  pname = "comfyui-crystools";
+  version = "1.26.0";
+
+  src = fetchFromGitHub {
+    owner = "crystian";
+    repo = "ComfyUI-Crystools";
+    tag = "1.26.0";
+    hash = "sha256-YMDt9+QXF7QpCajwRXYx6GEJDdRXFOo2fnQXUqNviVE=";
+  };
+
+  installName = "ComfyUI-Crystools";
+
+  # Crystools 1.26.0 targets the old ComfyUI menu;
+  # the current frontend places the monitor in .actionbar-container and the CSS no longer matches.
+  # Backport the upstream "fixed new ui" commit (2f18256c5b50) so the monitor is styled.
+  # Drop this when 1.27.4 is released and the package is bumped.
+  postPatch = ''
+    substituteInPlace web/styles.js \
+      --replace-fail 'extensions/comfyui-crystools/monitor.css' 'extensions/ComfyUI-Crystools/monitor.css'
+    substituteInPlace web/monitor.css \
+      --replace-fail '.comfyui-menu #crystools-monitors-root {' '#crystools-monitors-root {'
+    substituteInPlace web/monitorUI.js \
+      --replace-fail '.comfyui-menu #crystools-monitors-root .crystools-monitor .crystools-content' '#crystools-monitors-root .crystools-monitor .crystools-content'
+  '';
+
+  # torch, numpy, Pillow and psutil are already part of ComfyUI's environment.
+  pythonDeps =
+    ps:
+    with ps;
+    [
+      deepdiff
+      piexif
+      py-cpuinfo
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isAarch64) [ pynvml ];
+
+  meta = {
+    description = "Resource monitor, progress bar, metadata tools and debugging nodes for ComfyUI";
+    homepage = "https://github.com/crystian/ComfyUI-Crystools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knightfemale ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20935fc16b06..b334ac39a84e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2123,6 +2123,13 @@ with pkgs;
 
   buildComfyUICustomNode = callPackage ../by-name/co/comfyui/build-custom-node.nix { };
 
+  comfyui-custom-nodes = recurseIntoAttrs (
+    lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ../by-name/co/comfyui/custom-nodes;
+    }
+  );
+
   buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-go-plugin.nix { };
 
   buildNavidromeRustPlugin = callPackage ../by-name/na/navidrome/plugins/build-rust-plugin.nix { };

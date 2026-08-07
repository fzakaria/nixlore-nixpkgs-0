From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Fri, 07 Aug 2026 06:00:43 +0000
Message-ID: <550095.patch.e8631982c662@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095/commits/e8631982c6622476572892cbac688171a436c419
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-crystools/package.nix             | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix

diff --git a/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
new file mode 100644
index 000000000000..69fffb6ed54e
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildComfyUICustomNode,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+buildComfyUICustomNode (finalAttrs: {
+  pname = "comfyui-crystools";
+  version = "1.26.0";
+
+  src = fetchFromGitHub {
+    owner = "crystian";
+    repo = "ComfyUI-Crystools";
+    tag = finalAttrs.version;
+    hash = "sha256-YMDt9+QXF7QpCajwRXYx6GEJDdRXFOo2fnQXUqNviVE=";
+  };
+
+  installName = "ComfyUI-Crystools";
+
+  # Crystools 1.26.0 targets the old ComfyUI menu and requests its CSS from a
+  # lowercase extension path.  Backport the upstream fixes; drop these patches
+  # when 1.27.4 is released and the package is bumped.
+  patches = [
+    (fetchpatch {
+      name = "comfyui-crystools-new-ui.patch";
+      url = "https://github.com/crystian/ComfyUI-Crystools/commit/2f18256c5b5063937106f29a8e0a7db3ae3869b7.patch";
+      hash = "sha256-HqOZomqjkvlGnUGm2CK0BTXBZX9r4D41A91LrPcQuXM=";
+      includes = [
+        "web/monitor.css"
+        "web/monitorUI.js"
+      ];
+    })
+    (fetchpatch {
+      name = "comfyui-crystools-capitalized-css-path.patch";
+      url = "https://github.com/crystian/ComfyUI-Crystools/commit/c78eab182c5d5dd07ea394d76f3c1957ef427672.patch";
+      hash = "sha256-dUz7K/q6ZxUgCCFxdq22Iiedz8MXmubyR9ShGBOKGA4=";
+      includes = [ "web/styles.js" ];
+    })
+  ];
+
+  # ComfyUI already provides these, but list them explicitly so a dependency
+  # change cannot silently break Crystools.
+  pythonDeps =
+    ps:
+    with ps;
+    [
+      deepdiff
+      numpy
+      piexif
+      pillow
+      psutil
+      py-cpuinfo
+      torch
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

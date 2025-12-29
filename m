From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vulkanscenegraph: init at 1.1.12
Date: Mon, 29 Dec 2025 17:59:22 +0000
Message-ID: <475105.patch.06768e6ecc3e@nixpkgs.nixlore.dev>
In-Reply-To: <475105@nixpkgs.nixlore.dev>
References: <475105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475105/commits/06768e6ecc3ede9de0a25ba60636d65e2ceff18f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkanscenegraph/package.nix | 52 ++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulkanscenegraph/package.nix

diff --git a/pkgs/by-name/vu/vulkanscenegraph/package.nix b/pkgs/by-name/vu/vulkanscenegraph/package.nix
new file mode 100644
index 000000000000..553cc39e7f8c
--- /dev/null
+++ b/pkgs/by-name/vu/vulkanscenegraph/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  glslang,
+  libxcb,
+  vulkan-headers,
+  vulkan-loader,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vulkanscenegraph";
+  version = "1.1.12";
+
+  src = fetchFromGitHub {
+    owner = "vsg-dev";
+    repo = "VulkanSceneGraph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DdTfn8URLJkF5Nhkl8ZCq+brKK/T+9FipaeTON4Dsfw=";
+  };
+
+  patches = [
+    # make it compatible with glslang 16.x
+    (fetchpatch {
+      url = "https://github.com/vsg-dev/VulkanSceneGraph/commit/313865d420bba7bb3327460c367c7526f566a74e.patch";
+      hash = "sha256-hytv79AE70S/yBiI+n9RHGbHmYZW5388BiFh9l1auzU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    glslang
+    libxcb
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  meta = {
+    description = "Vulkan & C++17 based Scene Graph Project";
+    homepage = "http://www.vulkanscenegraph.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+  };
+})

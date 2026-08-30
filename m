From: "Albin Parou" <albin.parou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libblkio: init at 1.5.0
Date: Sun, 30 Aug 2026 15:26:25 +0000
Message-ID: <558085.patch.995f8449cda5@nixpkgs.nixlore.dev>
In-Reply-To: <558085@nixpkgs.nixlore.dev>
References: <558085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558085/commits/995f8449cda59adedf50ac02e096138b2ef6614c
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblkio/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/li/libblkio/package.nix

diff --git a/pkgs/by-name/li/libblkio/package.nix b/pkgs/by-name/li/libblkio/package.nix
new file mode 100644
index 000000000000..3475b828d7be
--- /dev/null
+++ b/pkgs/by-name/li/libblkio/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cargo,
+  docutils,
+  meson,
+  ninja,
+  python3,
+  rustc,
+  rustPlatform,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libblkio";
+  version = "1.5.0";
+
+  src = fetchFromGitLab {
+    owner = "libblkio";
+    repo = "libblkio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g1AZnBray3aAg+NQlUrBcYTeKS/zZv8URF/FNDpI/+g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-o8P+Uu/9jiS/PKf9FmiXthreK+MYa1nPi4eQB648hcE=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cargo
+    docutils # rst2man
+    meson
+    ninja
+    python3 # package-version.py
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs package-version.py src/cargo-build.sh
+  '';
+
+  doCheck = true;
+
+  # The remaining suites need real hardware (an NVMe namespace, a virtio-blk
+  # PCI device, a vDPA device or a running vhost-user server).
+  mesonCheckFlags = [
+    "--suite"
+    "generic"
+    "--suite"
+    "io_uring+parallel"
+  ];
+
+  meta = {
+    description = "Library for high-performance disk I/O";
+    longDescription = ''
+      libblkio provides a fast, block-device-oriented I/O API with drivers for
+      Linux io_uring, NVMe io_uring passthrough, and virtio-blk over
+      vhost-user, vhost-vdpa and VFIO PCI.
+    '';
+    homepage = "https://gitlab.com/libblkio/libblkio";
+    changelog = "https://gitlab.com/libblkio/libblkio/-/tags/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ Fumesover ];
+    platforms = lib.platforms.linux;
+  };
+})

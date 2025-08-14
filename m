From: "Joel Granados" <joel.granados.oss@joelgranados.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvfn: init at 5.1.0
Date: Thu, 14 Aug 2025 11:44:21 +0000
Message-ID: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
In-Reply-To: <433639@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639/commits/44d00e69a952195012f7106b7b29b6f5784041bc
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Joel Granados <joel.granados.oss@joelgranados.com>
---
 pkgs/by-name/li/libvfn/package.nix | 69 ++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/li/libvfn/package.nix

diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
new file mode 100644
index 000000000000..a523b0a150ce
--- /dev/null
+++ b/pkgs/by-name/li/libvfn/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  perl,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libvfn";
+  version = "5.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "SamsungDS";
+    repo = "libvfn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CEVjJVeDEEJcJX2/6fwKGBHDsxgN+pL7fJWvQ+iCh3Y=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    perl
+  ];
+
+  postPatch = ''
+    patchShebangs scripts/trace.pl scripts/ctags.sh scripts/sparse.py
+  '';
+
+  mesonFlags = [
+    (lib.mesonEnable "docs" false)
+    (lib.mesonEnable "libnvme" false)
+    (lib.mesonBool "profiling" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Zero-dependency library for interacting with PCIe-based NVMe devices from user-space";
+    longDescription = ''
+      libvfn is a zero-dependency library for interacting with PCIe-based NVMe
+      devices from user-space using the Linux kernel vfio-pci driver. The core
+      of the library is excessively low-level and aims to allow controller
+      verification and testing teams to interact with the NVMe device at the
+      register and queue level.
+    '';
+    homepage = "https://github.com/SamsungDS/libvfn";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ joelgranados ];
+
+    # Explicit list of tested platforms. The abstractions on other platforms
+    # are untested and might not work. More will be added as we test them.
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+  };
+})

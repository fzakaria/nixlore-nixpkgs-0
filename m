From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] OVMF-amdsev: init at 202605
Date: Thu, 23 Jul 2026 18:10:29 +0000
Message-ID: <544946.patch.d3ab261e9e22@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/d3ab261e9e2248e3774615f3ad113c8b26cbc8fa
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../OVMF-amdsev/61-edk2-ovmf-x64-amdsev.json  | 26 +++++++
 pkgs/by-name/ov/OVMF-amdsev/package.nix       | 70 +++++++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ov/OVMF-amdsev/61-edk2-ovmf-x64-amdsev.json
 create mode 100644 pkgs/by-name/ov/OVMF-amdsev/package.nix

diff --git a/pkgs/by-name/ov/OVMF-amdsev/61-edk2-ovmf-x64-amdsev.json b/pkgs/by-name/ov/OVMF-amdsev/61-edk2-ovmf-x64-amdsev.json
new file mode 100644
index 000000000000..2086d3688607
--- /dev/null
+++ b/pkgs/by-name/ov/OVMF-amdsev/61-edk2-ovmf-x64-amdsev.json
@@ -0,0 +1,26 @@
+{
+    "description": "OVMF with AMD SEV-* support, direct kernel boot",
+    "interface-types": [
+        "uefi"
+    ],
+    "mapping": {
+        "device": "memory",
+        "filename": "@firmware@"
+    },
+    "targets": [
+        {
+            "architecture": "x86_64",
+            "machines": [
+                "pc-q35-*"
+            ]
+        }
+    ],
+    "features": [
+        "amd-sev",
+        "amd-sev-es",
+        "amd-sev-snp"
+    ],
+    "tags": [
+
+    ]
+}
diff --git a/pkgs/by-name/ov/OVMF-amdsev/package.nix b/pkgs/by-name/ov/OVMF-amdsev/package.nix
new file mode 100644
index 000000000000..218a84e6e538
--- /dev/null
+++ b/pkgs/by-name/ov/OVMF-amdsev/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  edk2,
+  util-linux,
+  nasm,
+  acpica-tools,
+  debug ? false,
+}:
+
+edk2.mkDerivation "OvmfPkg/AmdSev/AmdSevX64.dsc" (finalAttrs: {
+  pname = "OVMF-amdsev";
+  version = lib.getVersion edk2;
+
+  outputs = [
+    "out"
+    "fd"
+  ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    util-linux
+    nasm
+    acpica-tools
+  ];
+  strictDeps = true;
+
+  hardeningDisable = [
+    "format"
+    "pic"
+    "fortify"
+  ];
+
+  buildFlags = lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ];
+  buildConfig = if debug then "DEBUG" else "RELEASE";
+
+  # The AmdSev platform embeds a grub image, built by the PREBUILD hook
+  # (OvmfPkg/AmdSev/Grub/grub.sh). Provide an empty grub.efi instead
+  # (the hook keeps an existing, newer grub.efi), like Fedora does.
+  # The resulting firmware supports direct kernel boot only.
+  postPatch = ''
+    touch OvmfPkg/AmdSev/Grub/grub.efi
+  '';
+
+  # AmdSevX64 only produces a unified firmware image. There is no
+  # CODE/VARS split: SEV-SNP attests the initial guest memory, so the
+  # image is mapped read-only via -bios instead of pflash.
+  postInstall = ''
+    mkdir -vp $fd/FV $fd/share/qemu/firmware
+    mv -v $out/FV/OVMF.fd $fd/FV/OVMF.amdsev.fd
+    substitute ${./61-edk2-ovmf-x64-amdsev.json} \
+      $fd/share/qemu/firmware/61-edk2-ovmf-x64-amdsev.json \
+      --subst-var-by firmware "$fd/FV/OVMF.amdsev.fd"
+  '';
+
+  dontPatchELF = true;
+
+  passthru = {
+    firmware = "${finalAttrs.finalPackage.fd}/FV/OVMF.amdsev.fd";
+    mergedFirmware = "${finalAttrs.finalPackage.fd}/FV/OVMF.amdsev.fd";
+  };
+
+  meta = {
+    description = "UEFI firmware with AMD SEV, SEV-ES and SEV-SNP support, direct kernel boot only";
+    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
+    license = lib.licenses.bsd2;
+    platforms = builtins.filter (lib.hasPrefix "x86_64-") edk2.meta.platforms;
+    maintainers = [ lib.maintainers.katexochen ];
+  };
+})

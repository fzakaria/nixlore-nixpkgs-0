From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] testSignedPackages.shim-signed: init
Date: Wed, 05 Aug 2026 02:32:03 +0000
Message-ID: <549373.patch.3c85327c3e7f@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/3c85327c3e7fb37b7ce57d91b7131997c9710884
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This signs the shim with the same vendor certificate that gets embedded
in the shim, which is not what you want for supporting Microsoft Secure
Boot keys. The Microsoft signature will require different handling in
future work, and is blocked on compliance anyway, but this is still
useful for having a uniform bootloader chain and MOK handling.
---
 .../by-name/sh/shim-signed/package.nix        | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/misc/signed-packages/by-name/sh/shim-signed/package.nix

diff --git a/pkgs/misc/signed-packages/by-name/sh/shim-signed/package.nix b/pkgs/misc/signed-packages/by-name/sh/shim-signed/package.nix
new file mode 100644
index 000000000000..753baa648b9f
--- /dev/null
+++ b/pkgs/misc/signed-packages/by-name/sh/shim-signed/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  lndir,
+  authenticodeCheckHook,
+  shim-unsigned,
+  autopen,
+  uefiSigningKey,
+  uefiCertificate,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "${finalAttrs.unsigned.pname}-signed";
+  inherit (finalAttrs.unsigned) version;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    lndir
+    authenticodeCheckHook
+  ];
+
+  authenticodeCertificate = uefiCertificate;
+
+  unsigned = shim-unsigned.override {
+    vendorCertFile = uefiCertificate;
+    defaultLoader = "\\\\systemd-boot${stdenvNoCC.hostPlatform.efiArch}.efi";
+  };
+
+  signedPes =
+    lib.genAttrs
+      [
+        finalAttrs.unsigned.target
+        finalAttrs.unsigned.mokManagerTarget
+        finalAttrs.unsigned.fallbackTarget
+      ]
+      (
+        peName:
+        autopen.authenticode.mkSignedPe {
+          inherit (finalAttrs.unsigned) pname version;
+          signingKey = uefiSigningKey;
+          certificate = uefiCertificate;
+          peFile = "${finalAttrs.unsigned}/share/shim/${peName}";
+        }
+      );
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -- "$out"
+    lndir "$unsigned" "$out"
+    for peName in "''${!signedPes[@]}"; do
+      ln -sf -- "''${signedPes[$peName]}" "$out/share/shim/$peName"
+    done
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = shim-unsigned.meta // {
+    description = "${shim-unsigned.meta.description} (signed)";
+  };
+})

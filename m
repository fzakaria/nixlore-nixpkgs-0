From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] testSignedPackages.fwupd-efi-signed: init
Date: Wed, 05 Aug 2026 02:32:01 +0000
Message-ID: <549373.patch.452def585735@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/452def58573597b597d342bf80d13a0e4f478be6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/signed-packages/by-name/.gitignore  |  0
 .../by-name/fw/fwupd-efi-signed/package.nix   | 57 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 delete mode 100644 pkgs/misc/signed-packages/by-name/.gitignore
 create mode 100644 pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix

diff --git a/pkgs/misc/signed-packages/by-name/.gitignore b/pkgs/misc/signed-packages/by-name/.gitignore
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix b/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix
new file mode 100644
index 000000000000..527fb9bd7837
--- /dev/null
+++ b/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  lndir,
+  authenticodeCheckHook,
+  fwupd-efi,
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
+  unsigned = fwupd-efi;
+
+  pePath = "libexec/fwupd/efi/fwupd${stdenvNoCC.hostPlatform.efiArch}.efi";
+
+  signedPe = autopen.authenticode.mkSignedPe {
+    inherit (finalAttrs.unsigned) pname version;
+    signingKey = uefiSigningKey;
+    certificate = uefiCertificate;
+    peFile = "${finalAttrs.unsigned}/${finalAttrs.pePath}";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p -- "$out/lib/pkgconfig"
+    substitute \
+      "$unsigned/lib/pkgconfig/fwupd-efi.pc" \
+      "$out/lib/pkgconfig/fwupd-efi.pc" \
+      --replace-fail "$unsigned" "$out"
+    lndir "$unsigned" "$out"
+    ln -sf -- "$signedPe" "$out/$pePath"
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = fwupd-efi.meta // {
+    description = "${fwupd-efi.meta.description} (signed)";
+  };
+})

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] testSignedPackages.systemd-boot-signed: init
Date: Wed, 05 Aug 2026 02:32:02 +0000
Message-ID: <549373.patch.f46d7676dbd9@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/f46d7676dbd9ddd45b3a4474373dfc916f16bc80
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/systemd-boot-signed/package.nix        | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/misc/signed-packages/by-name/sy/systemd-boot-signed/package.nix

diff --git a/pkgs/misc/signed-packages/by-name/sy/systemd-boot-signed/package.nix b/pkgs/misc/signed-packages/by-name/sy/systemd-boot-signed/package.nix
new file mode 100644
index 000000000000..c783010bd64b
--- /dev/null
+++ b/pkgs/misc/signed-packages/by-name/sy/systemd-boot-signed/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  autopen,
+  lndir,
+  authenticodeCheckHook,
+  systemd,
+  uefiSigningKey,
+  uefiCertificate,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "systemd-boot-signed";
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
+  authenticodeCheckExclude = [
+    # UKIs and addons are signed as a whole, not per stub.
+    "lib/systemd/boot/efi/*.stub"
+  ];
+
+  unsigned = systemd;
+
+  pePath = "lib/systemd/boot/efi/systemd-boot${stdenvNoCC.hostPlatform.efiArch}.efi";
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
+    mkdir -p $out/lib/systemd/boot/efi
+    lndir {"$unsigned","$out"}/lib/systemd/boot/efi
+    ln -sf "$signedPe" "$out/$pePath"
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A simple UEFI boot manager (signed)";
+    inherit (systemd.meta)
+      homepage
+      license
+      platforms
+      badPlatforms
+      identifiers
+      ;
+    teams = systemd.meta.teams ++ [ lib.teams.boot-security ];
+  };
+})

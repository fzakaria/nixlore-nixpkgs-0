From: "albertodonato" <albertodonato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nfci-nci: fail to build when enabled on 26.05
Date: Sat, 05 Dec 2026 00:15:44 +0000
Message-ID: <550459.c7428055127@nixpkgs.nixlore.dev>
In-Reply-To: <550459@nixpkgs.nixlore.dev>
References: <550459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550459#issuecomment-7428055127
X-GitHub-Login: albertodonato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still happens in 26.11, it seems to be due to an upstream install issue.

The following seems to fix it:

```diff
--- a/pkgs/os-specific/linux/nxp-pn5xx/default.nix
+++ b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
@@ -27,6 +27,21 @@ stdenv.mkDerivation (finalAttrs: {

   doInstallCheck = true;

+  # The upstream `install` target copies the .ko directly, bypassing kbuild's
+  # modules_install, so the kmodigest signing step (cmd_sign) never runs and no
+  # .ko.cer is produced for the modules aggregator.
+  installPhase = ''
+    runHook preInstall
+    local flagsArray=()
+    concatTo flagsArray makeFlags
+    make "''${flagsArray[@]}" \
+      -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
+      M="$PWD" INSTALL_MOD_PATH="$out" INSTALL_MOD_DIR=kernel/drivers/nfc \
+      modules_install
+    runHook postInstall
+  '';
+
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     echo 'SUBSYSTEM=="misc", KERNEL=="pn544", MODE="0666", GROUP="dialout"' > $out/etc/udev/rules.d/99-nxp-pn5xx.rules
```

From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] amazon-ec2-utils: name EBS volumes with nvme-cli
Date: Thu, 19 Nov 2026 10:13:00 +0000
Message-ID: <590319.patch.aab09f7b0823@nixpkgs.nixlore.dev>
In-Reply-To: <590319@nixpkgs.nixlore.dev>
References: <590319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590319/commits/aab09f7b08232ab6cc1b39d8c9b8415100bf77b9
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ebsnvme-id is a Python script. nvme-cli's Amazon plugin reads the same
device name.

Assisted-by: Claude:claude-opus-5-5
---
 .../am/amazon-ec2-utils/ebsnvme-bdev.sh       | 13 ++++++
 pkgs/by-name/am/amazon-ec2-utils/package.nix  | 45 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh

diff --git a/pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh b/pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh
new file mode 100644
index 000000000000..47e22ee47143
--- /dev/null
+++ b/pkgs/by-name/am/amazon-ec2-utils/ebsnvme-bdev.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env bash
+# Prints the device name an EBS volume is attached as, such as xvda, as ebsnvme-id -u does.
+
+# ebsnvme-id waits up to the kernel's default admin command timeout, 60 seconds.
+id_ctrl=$(@timeout@ 60 @nvme@ amzn id-ctrl "$1") || exit
+while read -r field _ value; do
+  case $field in
+    vid) vid=$value ;;
+    bdev) bdev=${value#/dev/} ;;
+  esac
+done <<<"$id_ctrl"
+@logger@ -t ebsnvme-bdev "$1: vid=$vid bdev=$bdev" || :
+[[ $vid == 0x1d0f && -n $bdev ]] && echo "$bdev"
diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 7a8fff173925..1f3ffb83bdd8 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   bash,
+  buildPackages,
   coreutils,
   curl,
   fetchFromGitHub,
@@ -10,7 +11,9 @@
   installShellFiles,
   makeWrapper,
   nix-update-script,
+  nvme-cli,
   python3,
+  replaceVars,
   stdenv,
   udevCheckHook,
   util-linux,
@@ -39,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace {51-ec2-hvm-devices,70-ec2-nvme-devices}.rules \
       --replace-fail /usr/sbin $out/bin
 
+    # Name EBS volumes with nvme-cli rather than the Python ebsnvme-id.
+    substituteInPlace 70-ec2-nvme-devices.rules \
+      --replace-fail "ebsnvme-id -u" ebsnvme-bdev
+
     substituteInPlace 53-ec2-read-ahead-kb.rules \
       --replace-fail /bin/awk ${lib.getExe gawk}
   '';
@@ -58,6 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 -t $out/bin ebsnvme ec2-metadata ec2nvme-nsid ec2udev-vbd
     cp -P ebsnvme-id $out/bin/
+    install -Dm755 ${
+      replaceVars ./ebsnvme-bdev.sh {
+        logger = lib.getExe' util-linux "logger";
+        nvme = lib.getExe nvme-cli;
+        timeout = lib.getExe' coreutils "timeout";
+      }
+    } $out/bin/ebsnvme-bdev
 
     install -Dm644 -t $out/lib/udev/rules.d *.rules
 
@@ -95,6 +109,37 @@ stdenv.mkDerivation (finalAttrs: {
     $out/bin/ebsnvme --help
     $out/bin/ebsnvme-id --help 2>&1 | grep -q 'usage: ebsnvme-id id'
 
+    ${lib.optionalString buildPackages.shellcheck-minimal.compiler.bootstrapAvailable "${lib.getExe buildPackages.shellcheck-minimal} $out/bin/ebsnvme-bdev"}
+
+    # udev runs it without PATH. Reaching nvme-cli, which rejects /dev/null, shows it still works.
+    rc=0
+    env -i $out/bin/ebsnvme-bdev /dev/null 2> stderr || rc=$?
+    [[ $rc == 1 ]]
+    grep -q 'Inappropriate ioctl' stderr
+
+    # Feed a copy the lines of `nvme amzn id-ctrl` it reads, still without PATH.
+    mkdir fake-nvme
+    cat > fake-nvme/nvme <<EOF
+    #!/bin/sh
+    [ -n "\$HANG" ] && exec ${lib.getExe' coreutils "sleep"} 600
+    echo "vid       : \$VID"
+    echo "bdev      : \$BDEV"
+    EOF
+    chmod +x fake-nvme/nvme
+    cp $out/bin/ebsnvme-bdev fake-nvme/
+    substituteInPlace fake-nvme/ebsnvme-bdev --replace-fail ${lib.getExe nvme-cli} $PWD/fake-nvme/nvme
+    bdev() { env -i VID=$1 BDEV=$2 fake-nvme/ebsnvme-bdev /dev/nvme0n1; }
+    [[ $(bdev 0x1d0f /dev/xvda) == xvda ]]
+    [[ $(bdev 0x1d0f sdf) == sdf ]]
+    (! bdev 0x1b36 xvda)
+    (! bdev 0x1d0f "")
+
+    # The helper gives up on a hung nvme after the timeout, cut to a second here.
+    substituteInPlace fake-nvme/ebsnvme-bdev --replace-fail "timeout 60 " "timeout 1 "
+    rc=0
+    timeout -s KILL 10 env -i HANG=1 fake-nvme/ebsnvme-bdev /dev/nvme0n1 || rc=$?
+    [[ $rc == 124 ]]
+
     runHook postInstallCheck
   '';
 

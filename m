From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vm: add a tiny Windows (Validation OS)
Date: Fri, 20 Feb 2026 11:25:28 +0000
Message-ID: <492435.patch.dec2a956a320@nixpkgs.nixlore.dev>
In-Reply-To: <492435@nixpkgs.nixlore.dev>
References: <492435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492435/commits/dec2a956a32084c644309b828993984cc410d35a
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix             |   5 +
 pkgs/build-support/vm/windows/Winlogon.reg    |   4 +
 pkgs/build-support/vm/windows/default.nix     | 114 ++++++++++++++++++
 .../build-support/vm/windows/test-windows-key |   7 ++
 .../vm/windows/test-windows-key.pub           |   1 +
 5 files changed, 131 insertions(+)
 create mode 100644 pkgs/build-support/vm/windows/Winlogon.reg
 create mode 100644 pkgs/build-support/vm/windows/default.nix
 create mode 100644 pkgs/build-support/vm/windows/test-windows-key
 create mode 100644 pkgs/build-support/vm/windows/test-windows-key.pub

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 56cded54d861..dba8f98af6b6 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1576,6 +1576,10 @@ let
     `debDistros' sets.
   */
   diskImages = lib.mapAttrs (name: f: f { }) diskImageFuns;
+
+  windows = pkgs.callPackage ./windows {
+    inherit qemu-common customQemu;
+  };
 in
 {
   inherit
@@ -1610,6 +1614,7 @@ in
     runInLinuxVM
     stage1Init
     stage2Init
+    windows
     vmRunCommand
     ;
 }
diff --git a/pkgs/build-support/vm/windows/Winlogon.reg b/pkgs/build-support/vm/windows/Winlogon.reg
new file mode 100644
index 000000000000..042ab52dbddb
--- /dev/null
+++ b/pkgs/build-support/vm/windows/Winlogon.reg
@@ -0,0 +1,4 @@
+Windows Registry Editor Version 5.00
+
+[HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon]
+"Shell"="cmd /k c:\\windows\\System32\\startnet.valos.cmd"
diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
new file mode 100644
index 000000000000..22aa3f47dd9e
--- /dev/null
+++ b/pkgs/build-support/vm/windows/default.nix
@@ -0,0 +1,114 @@
+{ lib
+, fetchurl
+, writeScript
+, qemu
+, runCommand
+, writeText
+, p7zip
+, libguestfs-with-appliance
+, chntpw
+, netcat
+, openssh
+
+, OVMF
+, efiFirmware ? OVMF.fd.firmware
+
+, qemu-common
+, customQemu ? null
+}:
+
+rec {
+  validationIso = fetchurl {
+    url = "https://software-static.download.prss.microsoft.com/dbazure/998969d5-f34g-4e03-ac9d-1f9786c66749/26100.7019.251023-1855.ge_release_svc_prod3_amd64fre_en-us_VALIDATIONOS.iso";
+    sha256 = "sha256-gHWQkjXi4ALAtB8q7F8b8hFoQ1lZThrFq9ivD3m/oGc=";
+    meta.license = lib.licenses.unfree;
+  };
+
+  startupScript = commands: writeText "startnet.valos.cmd" ''
+    @ECHO OFF
+    IF NOT DEFINED StartupRun (
+      ${commands}
+      SET StartupRun=1
+    )
+  '';
+
+  makeValidationVhdx = startupCommands: runCommand "ValidationOS.vhdx" {
+    nativeBuildInputs = [ p7zip libguestfs-with-appliance chntpw ];
+    meta.license = lib.licenses.unfree;
+  } ''
+    7z x ${validationIso} ValidationOS.vhdx
+    mv ValidationOS.vhdx $out
+
+    export HOME=$(mktemp -d)
+    guestfish -a $out -m /dev/sda4 upload ${startupScript startupCommands} /Windows/System32/startnet.valos.cmd
+    guestfish -a $out -m /dev/sda4 download /Windows/System32/config/SOFTWARE SOFTWARE
+    echo "y" | reged -I SOFTWARE "HKEY_LOCAL_MACHINE\SOFTWARE" ${./Winlogon.reg} || true # reged exits 2 for successful writes!
+    guestfish -a $out -m /dev/sda4 upload SOFTWARE /Windows/System32/config/SOFTWARE
+  '';
+
+  validationVhdx = makeValidationVhdx ''
+    netsh.exe advfirewall set allprofiles state off
+    echo ${lib.trim (builtins.readFile ./test-windows-key.pub)} > C:\ProgramData\ssh\administrators_authorized_keys
+  '';
+
+  qemuCommandWindows = ''
+    ${if (customQemu != null) then customQemu else (qemu-common.qemuBinary qemu)} \
+      -m 512 \
+      -netdev user,id=net0,hostfwd=tcp::2222-:22 \
+      -device e1000e,netdev=net0 \
+      -drive if=pflash,format=raw,unit=0,readonly=on,file=${efiFirmware} \
+      ''${diskImage:+-hda $diskImage} \
+      $QEMU_OPTS
+  '';
+
+  runWithWindowsSsh = name: command: runCommand name {
+    SSH_USERNAME = "Administrator";
+    SSH_PORT = 2222;
+    MAX_WAIT = 30;
+    QEMU_OPTS = [ "-nographic" ];
+
+    requiredSystemFeatures = [ "kvm" ];
+    nativeBuildInputs = [
+      qemu
+      netcat
+      openssh
+    ];
+    buildInputs = [
+      OVMF.fd
+    ];
+   } ''
+    cp "${validationVhdx}" ValidationOS.vhdx
+    chmod u+w ValidationOS.vhdx
+
+    export diskImage=$PWD/ValidationOS.vhdx
+    set -x
+    ${lib.trim qemuCommandWindows} &
+    set +x
+    QEMU_PID=$!
+
+    SSH_ARGS="-o StrictHostKeyChecking=no -i ${./test-windows-key}"
+    SSH="ssh $SSH_ARGS -p $SSH_PORT $SSH_USERNAME@127.0.0.1"
+
+    echo "Waiting for SSH..."
+    for i in $(seq 1 "$MAX_WAIT"); do
+      if $SSH -o ConnectTimeout=1 -n >/dev/null 2>&1; then
+        echo "SSH is up"
+        break
+      fi
+      sleep 1
+    done
+
+    if [ "$i" -eq "$MAX_WAIT" ]; then
+      echo "SSH never came up" >&2
+      exit 1
+    fi
+
+    ${command}
+
+    kill $QEMU_PID || true
+  '';
+
+  version = runWithWindowsSsh "windows-version" ''
+    $SSH "ver" > $out
+  '';
+}
diff --git a/pkgs/build-support/vm/windows/test-windows-key b/pkgs/build-support/vm/windows/test-windows-key
new file mode 100644
index 000000000000..0dee0627140a
--- /dev/null
+++ b/pkgs/build-support/vm/windows/test-windows-key
@@ -0,0 +1,7 @@
+-----BEGIN OPENSSH PRIVATE KEY-----
+b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
+QyNTUxOQAAACBc4uB4Yy8VlKi1LjXq3ffmXVYbelmFpi3t51VwJbGKAQAAAJiWRBIylkQS
+MgAAAAtzc2gtZWQyNTUxOQAAACBc4uB4Yy8VlKi1LjXq3ffmXVYbelmFpi3t51VwJbGKAQ
+AAAEC8A4pAkHh2vULJndb90ejj6SqpMLcETxXGSdHSwCJe/1zi4HhjLxWUqLUuNerd9+Zd
+Vht6WYWmLe3nVXAlsYoBAAAAFGJtY2tlbm5hQHRob3VnaHRsZXNzAQ==
+-----END OPENSSH PRIVATE KEY-----
diff --git a/pkgs/build-support/vm/windows/test-windows-key.pub b/pkgs/build-support/vm/windows/test-windows-key.pub
new file mode 100644
index 000000000000..5b1b36d49120
--- /dev/null
+++ b/pkgs/build-support/vm/windows/test-windows-key.pub
@@ -0,0 +1 @@
+ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFzi4HhjLxWUqLUuNerd9+ZdVht6WYWmLe3nVXAlsYoB

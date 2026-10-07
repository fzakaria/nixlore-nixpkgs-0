From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vmTools.runInLinuxVM: add run-vm --shell and a power-off hint
Date: Wed, 07 Oct 2026 22:16:18 +0000
Message-ID: <571522.patch.10636487341d@nixpkgs.nixlore.dev>
In-Reply-To: <571522@nixpkgs.nixlore.dev>
References: <571522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571522/commits/10636487341dbdc36eb51d23dff4e54c55e3bb09
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The run-vm script that a failed build leaves behind with -K only drops
into a shell when the VM has a disk image, because the marker for
"already ran once" lives on it. With a tmpfs root it just runs the
build again. `./run-vm --shell` now always boots into the shell.

The shell's greeting also says how to power the VM off, since a
distribution image may have no poweroff on PATH.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fbcf3c425a57..5ca69fa75138 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -244,10 +244,10 @@ let
     ${coreutils}/bin/chmod 755 /run/modprobe
     echo /run/modprobe > /proc/sys/kernel/modprobe
 
-    # For debugging: if this is the second time this image is run,
-    # then don't start the build again, but instead drop the user into
-    # an interactive shell.
-    if test -n "$origBuilder" -a ! -e /.debug; then
+    # For debugging: if this is the second time this image is run, or
+    # `run-vm --shell` asked for it, then don't start the build again,
+    # but instead drop the user into an interactive shell.
+    if test -n "$origBuilder" -a ! -e /.debug -a ! -e /tmp/xchg/debug-shell; then
       exec < /dev/null
       ${coreutils}/bin/touch /.debug
       declare -a argsArray=()
@@ -262,6 +262,7 @@ let
       export PATH=/bin:/usr/bin:${coreutils}/bin
       echo "Starting interactive shell..."
       echo "(To run the original builder: \$origBuilder \$origArgs)"
+      echo "(To power off the VM: ${busybox}/bin/poweroff -f, or Ctrl-A X)"
       exec ${busybox}/bin/setsid ${bashInteractive}/bin/bash < /dev/${qemu-common.qemuSerialDevice} &> /dev/${qemu-common.qemuSerialDevice}
     fi
   '';
@@ -330,6 +331,12 @@ let
       ${coreutils}/bin/cat > ./run-vm <<EOF
       #! ${bash}/bin/sh
       ''${diskImage:+diskImage=$diskImage}
+      # \`./run-vm --shell\` boots into an interactive shell instead of the build.
+      if [ "\''${1-}" = --shell ]; then
+        ${coreutils}/bin/touch xchg/debug-shell
+      else
+        ${coreutils}/bin/rm -f xchg/debug-shell
+      fi
       ${startVirtiofsd}
 
       ${qemuCommand}

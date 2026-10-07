From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools.runInLinuxVM: record the builder's exit status when it fails
Date: Wed, 07 Oct 2026 21:32:28 +0000
Message-ID: <571508.patch.cda6e48a9b5d@nixpkgs.nixlore.dev>
In-Reply-To: <571508@nixpkgs.nixlore.dev>
References: <571508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571508/commits/cda6e48a9b5d4e8f5bea486f38ff029ef3b52f3b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 97ed6b4565e76 stage2Init runs under set -euo pipefail. A failing
builder then ended the script before it wrote in-vm-exit, PID 1 exited
and the kernel panicked, and the host only reported "Virtual machine
didn't produce an exit code." Record the status explicitly, so the build
fails with the builder's own exit code again.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index fdd10e2b5b7b..4711bee75278 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -252,8 +252,10 @@ let
       ${coreutils}/bin/touch /.debug
       declare -a argsArray=()
       concatTo argsArray origArgs
-      "$origBuilder" "''${argsArray[@]}"
-      echo $? > /tmp/xchg/in-vm-exit
+      # Record the builder's status even when it fails: under `set -e` a
+      # failing builder would otherwise end this script, and with it PID 1.
+      "$origBuilder" "''${argsArray[@]}" && exitCode=0 || exitCode=$?
+      echo $exitCode > /tmp/xchg/in-vm-exit
 
       ${busybox}/bin/mount -o remount,ro dummy /
 

From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] util-linux: add passthru.tests.withCheck
Date: Fri, 12 Dec 2025 12:51:30 +0000
Message-ID: <470137.patch.a75b43f01bca@nixpkgs.nixlore.dev>
In-Reply-To: <470137@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137/commits/a75b43f01bca20b6d423f13f7c41a33d45d8dad6
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `passthru.tests.withCheck` derivation that runs the upstream test-suite for util-linux.

It skips incompatible tests that are known to fail in the sandboxed environment.
---
 pkgs/by-name/ut/util-linux/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index bfabdf565486..6db5de67d366 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -33,6 +33,9 @@
   withLastlog ? !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform pam,
   gitUpdater,
   nixosTests,
+  # For tests
+  bash,
+  e2fsprogs,
 }:
 
 # lastlog requires PAM, or else it's broken.
@@ -218,6 +221,58 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       inherit (nixosTests) pam-lastlog;
+
+      withCheck = finalAttrs.finalPackage.overrideAttrs (old: {
+        nativeCheckInputs = [
+          e2fsprogs
+        ];
+
+        doCheck = true;
+
+        postPatch = old.postPatch or "" + ''
+          patchShebangs tests
+
+          # enosys: replace /bin/false with the one from coreutils
+          sed -i "s@/bin/false@${lib.getExe' coreutils "false"}@" tests/helpers/test_enosys.c
+
+          # silence errors from trying to write to closed pipe
+          sed -i "s@| head -1@2>/dev/null | head -1@" tests/ts/findmnt/df-options
+
+          # coresched: replace /bin/bash with the Nix store path to bash
+          sed -i "s@ /bin/bash\b@ ${lib.getExe' bash "bash"}@" tests/ts/coresched/coresched
+
+          # patch shebang in tests/ts/mount/special
+          sed -i "s|#!/bin/bash|#!${bash}/bin/bash|" tests/ts/mount/special
+        '';
+
+        preCheck = ''
+          # skip tests that are incompatible/unreliable with the sandbox environment
+          exclude=(
+            fadvise/drop
+            fincore/count
+            fallocate/fallocate
+            lsfd/column-ainodeclass
+            lsfd/column-type
+            lsfd/mkfds-netlink-protocol
+            lsfd/mkfds-tcp6
+            lsfd/mkfds-tcp
+            lsfd/mkfds-unix-dgram
+            lsfd/mkfds-unix-stream-requiring-sockdiag
+            lsfd/mkfds-socketpair
+            lsfd/option-inet
+            lsfd/mkfds-udp
+            lsfd/mkfds-udp6
+            lsfd/mkfds-udp-lite
+            lsfd/mkfds-udp6-lite
+            lsfd/option-inet-udplite
+            lsblk/lsblk
+          )
+
+          checkFlagsArray+=(
+            "TESTS_COMPONENTS=--exclude=\"''${exclude[*]}\""
+          )
+        '';
+      });
     };
   }
   // lib.optionalAttrs (!isMinimal) {

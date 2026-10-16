From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.etc: check that symlinks to directories survive activation
Date: Fri, 16 Oct 2026 19:22:17 +0000
Message-ID: <574946.patch.8a9dc0481520@nixpkgs.nixlore.dev>
In-Reply-To: <574946@nixpkgs.nixlore.dev>
References: <574946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574946/commits/8a9dc04815208f43310a9217d36b3d25ae04d1c4
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A second activation watches /etc with inotify and fails if the symlink
to a directory gets deleted instead of replaced.

Assisted-by: oh-my-pi (Claude Opus 5.5)
---
 nixos/modules/system/etc/test.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/system/etc/test.nix b/nixos/modules/system/etc/test.nix
index 9d07bbbf548e..16435d068d04 100644
--- a/nixos/modules/system/etc/test.nix
+++ b/nixos/modules/system/etc/test.nix
@@ -3,6 +3,7 @@
   coreutils,
   fakechroot,
   fakeroot,
+  inotify-tools,
   evalMinimalConfig,
   pkgsModule,
   runCommand,
@@ -25,6 +26,7 @@ let
         text = hostsText;
         mode = "0751";
       };
+      environment.etc."dirlink".source = dirlinkTarget;
     }
   );
   passwdText = ''
@@ -35,6 +37,7 @@ let
     ::1 localhost
     # testing...
   '';
+  dirlinkTarget = runCommand "dirlink-target" { } "mkdir $out";
 in
 lib.recurseIntoAttrs {
   test-etc-vm = vmTools.runInLinuxVM (
@@ -46,6 +49,16 @@ lib.recurseIntoAttrs {
       diff /etc/passwd ${writeText "expected-passwd" passwdText}
       [[ 751 = $(stat --format %a /etc/hosts) ]]
       diff /etc/hosts ${writeText "expected-hosts" hostsText}
+      [[ -L /etc/dirlink && -d /etc/dirlink ]]
+      # A second activation must replace the symlink to a directory atomically, never remove it.
+      ${inotify-tools}/bin/inotifywait --monitor --event delete --format %f --outfile deleted /etc 2> inotify.log &
+      until grep -q "Watches established" inotify.log; do sleep 0.1; done
+      ${node.config.system.build.etcActivationCommands}
+      kill $!
+      if grep -qx dirlink deleted; then
+        echo "/etc/dirlink was removed during activation"
+        exit 1
+      fi
       set +x
       touch $out
     ''

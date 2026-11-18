From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: skip overlay fileSystems
Date: Wed, 18 Nov 2026 16:48:58 +0000
Message-ID: <589994.patch.6d1d82cf3095@nixpkgs.nixlore.dev>
In-Reply-To: <589994@nixpkgs.nixlore.dev>
References: <589994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589994/commits/6d1d82cf30955830c539fe1364ea4ece6798efc8
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip emitting fileSystems entries for overlay mounts. Container
runtimes create these all the time on Linux hosts; they cannot be
recreated at boot, so generating them makes the installation enter
emergency mode after a nixos-install or hardware-configuration.nix
edit/rerun (as described in #588860).

Related to #588860.

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 2c97757b7903..91d89aa0ee9f 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -443,6 +443,14 @@ EOF
         next;
     }
 
+    # Skip overlay filesystems. They are commonly mounted by container
+    # runtimes (Docker, containerd, etc.) and are meaningless to recreate at
+    # boot, so emitting them would leave the system unbootable.
+    if ($fsType eq "overlay") {
+        print STDERR "warning: don't know how to emit ‘fileSystem’ option for overlay filesystem ‘$mountPoint’\n";
+        next;
+    }
+
     # Is this a mount of a loopback device?
     my @extraOptions;
     if ($device =~ /\/dev\/loop(\d+)/) {

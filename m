From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] nixos-install-tools: handle spaces in mount paths
Date: Fri, 23 Oct 2026 05:34:59 +0000
Message-ID: <577672.patch.ae813a00c8bc@nixpkgs.nixlore.dev>
In-Reply-To: <577672@nixpkgs.nixlore.dev>
References: <577672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577672/commits/ae813a00c8bc450a61c453152ed70ea165c8fb8a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a btrfs or bcachefs mountpoint has a space or some other special
characters, these will mangle the command that nixos-generate-config
runs to get information about the mount.  Avoid this by switching from
the "magic" form of calling the `open` function to the "three-argument"
form, where each command argument is specified separately.

https://perldoc.perl.org/functions/open#Whitespace-and-special-characters-in-the-filename-argument

Fixes #491738
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 96d0d68e5c93..ac406d2dfce3 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -24,8 +24,7 @@ sub uniq {
 }
 
 sub runCommand {
-    my ($cmd) = @_;
-    open FILE, "$cmd 2>&1 |" or die "Failed to execute: $cmd\n";
+    open FILE, "-|", @_ or die "Failed to execute: @_\n";
     my @ret = <FILE>;
     close FILE;
     return ($?, @ret);
@@ -458,7 +457,7 @@ EOF
 
     # Is this a btrfs filesystem?
     if ($fsType eq "btrfs") {
-        my ($status, @info) = runCommand("@btrfs@ subvol show $rootDir$mountPoint");
+        my ($status, @info) = runCommand("@btrfs@", "subvol", "show", "$rootDir$mountPoint");
         if ($status != 0 || join("", @info) =~ /ERROR:/) {
             die "Failed to retrieve subvolume info for $mountPoint\n";
         }
@@ -505,7 +504,7 @@ EOF
     # This should work for single and multi-device systems.
     # still needs subvolume support
     if ($fsType eq "bcachefs") {
-        my ($status, @info) = runCommand("@bcachefs@ fs usage $rootDir$mountPoint");
+        my ($status, @info) = runCommand("@bcachefs@", "fs", "usage", "$rootDir$mountPoint");
         my $UUID = $info[0];
 
         if ($status == 0 && $UUID =~ /^Filesystem:[ \t\n]*([0-9a-z-]+)/) {

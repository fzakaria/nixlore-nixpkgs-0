From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Sun, 30 Aug 2026 12:22:38 +0000
Message-ID: <517382.c5468657466@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-5468657466
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee what do you think about this alternative patch?
```diff
commit e70c26961740aaa05678c2781bce5f24661418c3
Author: Jamie Magee <jamie.magee@gmail.com>
Date:   Wed May 6 09:30:12 2026 -0700

    linux/kernel: support empty-string values via lib.kernel.freeform ""
    
    Resolves #516936
    
    Assisted-by: GitHub Copilot (Claude Opus 4.8)

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 115b55d98143..b5f9803f9daf 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -70,9 +70,7 @@ let
         ];
 
     in
-    if (val == "") then
-      "\"\""
-    else if val == "y" || val == "m" || val == "n" then
+    if val == "y" || val == "m" || val == "n" then
       val
     else if all isNumber (stringToCharacters val) then
       val
@@ -87,6 +85,9 @@ let
   #       VIRTIO_BLK y
   #       VIRTIO_CONSOLE n
   #       NET_9P_VIRTIO? y
+  #       LOCALVERSION
+  #
+  # A line without a value represents an empty string.
   #
   # Borrowed from copumpkin https://github.com/NixOS/nixpkgs/pull/12158
   # returns a string, expr should be an attribute set
@@ -100,9 +101,8 @@ let
         let
           val = if item.freeform != null then item.freeform else item.tristate;
         in
-        optionalString (val != null) (
-          if (item.optional) then "${key}? ${mkValue val}\n" else "${key} ${mkValue val}\n"
-        );
+        optionalString (val != null)
+          "${key}${optionalString item.optional "?"}${optionalString (val != "") " ${mkValue val}"}\n";
 
       mkConf = cfg: concatStrings (mapAttrsToList mkConfigLine cfg);
     in
@@ -119,6 +119,7 @@ in
       example = ''
         USB? y
         DEBUG n
+        LOCALVERSION
       '';
       description = ''
         The result of converting the structured kernel configuration in settings
diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
index 18d1f2150562..d1842623355a 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ b/pkgs/os-specific/linux/kernel/generate-config.pl
@@ -4,10 +4,10 @@
 # and otherwise uses the default answer (as determined by the default
 # config for the architecture).  Overrides are read from the file
 # $KERNEL_CONFIG, which on each line contains an option name and an
-# answer, e.g. "EXT2_FS_POSIX_ACL y".  The script warns about ignored
-# options in $KERNEL_CONFIG, and barfs if `make config' selects
-# another answer for an option than the one provided in
-# $KERNEL_CONFIG.
+# answer, e.g. "EXT2_FS_POSIX_ACL y".  A name without an answer means
+# an empty string.  The script warns about ignored options in
+# $KERNEL_CONFIG, and barfs if `make config' selects another answer
+# for an option than the one provided in $KERNEL_CONFIG.
 
 use strict;
 use IPC::Open2;
@@ -22,15 +22,19 @@ my $buildRoot = $ENV{'BUILD_ROOT'};
 my $makeFlags = $ENV{'MAKE_FLAGS'};
 $SIG{PIPE} = 'IGNORE';
 
-# Read the answers.
+# Read the answers. A record without a value represents an empty string.
 my %answers;
 my %requiredAnswers;
 open ANSWERS, "<$ENV{KERNEL_CONFIG}" or die "Could not open answer file";
 while (<ANSWERS>) {
     chomp;
     s/#.*//;
-    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(.*\S)\s*$/) {
-        $answers{$1} = $3;
+    if (/^\s*([A-Za-z0-9_]+)(\?)?(?:\s+(.*\S))?\s*$/) {
+        if (defined $3) {
+            $answers{$1} = $3;
+        } else {
+            $answers{$1} = "";
+        }
         $requiredAnswers{$1} = !(defined $2);
     } elsif (!/^\s*$/) {
         die "invalid config line: $_";
@@ -140,20 +144,32 @@ runConfig;
 # Read the final .config file and check that our answers are in
 # there.  `make config' often overrides answers if later questions
 # cause options to be selected.
+#
+# While reading, also rewrite any option that was requested as an empty
+# string: `make config` treats an empty interactive answer as "use the
+# default", so a non-empty defconfig value (e.g. CONFIG_LOCALVERSION="-v8")
+# must be replaced directly in the file. Options missing from .config stay
+# absent, so the validation below still reports them as unused.
 my %config;
-open CONFIG, "<$buildRoot/.config" or die "Could not read .config";
-while (<CONFIG>) {
-    chomp;
-    if (/^CONFIG_([A-Za-z0-9_]+)="(.*)"$/) {
-        # String options have double quotes, e.g. 'CONFIG_NLS_DEFAULT="utf8"' and allow escaping.
-        ($config{$1} = $2) =~ s/\\([\\"])/$1/g;
-    } elsif (/^CONFIG_([A-Za-z0-9_]+)=(.*)$/) {
-        $config{$1} = $2;
-    } elsif (/^# CONFIG_([A-Za-z0-9_]+) is not set$/) {
-        $config{$1} = "n";
+{
+    local @ARGV = ("$buildRoot/.config");
+    local $^I = ""; # edit in place
+    while (<>) {
+        if (/^CONFIG_([^=]+)=/ && exists $answers{$1} && $answers{$1} eq "") {
+            $_ = "CONFIG_$1=\"\"\n";
+        }
+        chomp(my $line = $_);
+        if ($line =~ /^CONFIG_([A-Za-z0-9_]+)="(.*)"$/) {
+            # String options have double quotes, e.g. 'CONFIG_NLS_DEFAULT="utf8"' and allow escaping.
+            ($config{$1} = $2) =~ s/\\([\\"])/$1/g;
+        } elsif ($line =~ /^CONFIG_([A-Za-z0-9_]+)=(.*)$/) {
+            $config{$1} = $2;
+        } elsif ($line =~ /^# CONFIG_([A-Za-z0-9_]+) is not set$/) {
+            $config{$1} = "n";
+        }
+        print;
     }
 }
-close CONFIG;
 
 my $ret = 0;
 foreach my $name (sort (keys %answers)) {
```
I tested it and it works too, and I find it a bit more readable, and no extra variables are used, and `.config` is being written only once. I think that this is even more inline with what @alyssais requested in https://github.com/NixOS/nixpkgs/pull/517382#discussion_r3422530712 .

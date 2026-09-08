From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: support empty-string values via `lib.kernel.freeform ""`
Date: Tue, 08 Sep 2026 23:14:39 +0000
Message-ID: <517382.c5593162209@nixpkgs.nixlore.dev>
In-Reply-To: <517382@nixpkgs.nixlore.dev>
References: <517382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517382#issuecomment-5593162209
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I had the following patch locally waiting to be pushed out which handles this far more straightforwardly:
```diff
Commit ID: a4bccf21a6ac92d2d511f469e4ae38226cd4fec6
Change ID: pksuvuypqmuutzspvnlmqroxoxosnmzp
Author   : Emily <vcs@emily.moe> (2026-08-17 08:48:32)
Committer: Emily <vcs@emily.moe> (2026-09-08 23:10:11)

    buildLinux: support empty string configuration values

    This is meaningful for e.g. `SYSTEM_TRUSTED_KEYS`, and the upstream
    documentation has examples of using `scripts/config` to set an empty
    string in this way.

    Of course, driving the interactive configuration script this way is
    horrible in general and this whole thing should probably be rewritten,
    but this seems fine at a pinch.

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 115b55d981..58b13ece06 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -70,9 +70,7 @@
         ];
 
     in
-    if (val == "") then
-      "\"\""
-    else if val == "y" || val == "m" || val == "n" then
+    if val == "y" || val == "m" || val == "n" then
       val
     else if all isNumber (stringToCharacters val) then
       val
diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
index 18d1f21505..bed4b9ca95 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ b/pkgs/os-specific/linux/kernel/generate-config.pl
@@ -29,7 +29,7 @@
 while (<ANSWERS>) {
     chomp;
     s/#.*//;
-    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(.*\S)\s*$/) {
+    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(.*\S?)\s*$/) {
         $answers{$1} = $3;
         $requiredAnswers{$1} = !(defined $2);
     } elsif (!/^\s*$/) {
@@ -131,6 +131,18 @@
     waitpid $pid, 0;
 }
 
+# `make config` interprets an empty line as taking the previous/default
+# value of an option, so we need to set empty values ahead of time.
+foreach my $name (keys %answers) {
+    if ($answers{$name} eq "") {
+        system(
+            "$ENV{SRC}/scripts/config",
+            "--file", "$buildRoot/.config",
+            "--set-str", $name, "",
+        ) == 0 or die "Could not set empty $name";
+    }
+}
+
 # Run `make config' several times to converge on the desired result.
 # (Some options may only become available after other options are
 # set in a previous run.)
```

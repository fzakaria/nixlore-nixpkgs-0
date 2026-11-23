From: "Andrey Albershteyn" <aalbersh@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/generate-config: add an option to ignore requested 'no' if not asked
Date: Mon, 23 Nov 2026 15:54:44 +0000
Message-ID: <592167.patch.38d5a1abeac6@nixpkgs.nixlore.dev>
In-Reply-To: <592167@nixpkgs.nixlore.dev>
References: <592167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592167/commits/38d5a1abeac6b0fd772cea00fcfff75ae223b741
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If ignoreConfigErrors is set, we would like to error out if any of the
passed options wasn't asked by the kernel configuration system. However,
there's many options in linux configuration which depend on other
options and are automatically disabled if parent option is disabled.

If user explicitly passed 'no' for parent and child option, the script
will fail as kernel configuration system will not ask for child option
value (it's 'no' as parent is 'no').

Add an flag to the generate-config.pl to ignore 'no' answers which were
not asked by kernel configuration system.
---

Notes:
    This could be used by a module while merging with default config
    options. For example, EXT4_FS_POSIX_ACL depends on EXT4_FS in
    Kconfig, so disabling the parent drops the child from .config
    entirely and the child's wanted 'no' is never asked:

    # common module default
    structuredExtraConfig = with lib.kernel; {
        EXT4_FS = yes;
        EXT4_FS_POSIX_ACL = yes;  # has to be explicitly enabled
    };

    # variation somewhere else in the code
    structuredExtraConfig = with lib.kernel; {
        EXT4_FS = lib.mkForce no;
        EXT4_FS_POSIX_ACL = lib.mkForce no;  # overrides the default
    };
    ignoreMissingN = true;
---
 pkgs/os-specific/linux/kernel/generate-config.pl | 11 ++++++++++-
 pkgs/os-specific/linux/kernel/generic.nix        |  6 +++++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
index 173a899292c3..447490942bd2 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ b/pkgs/os-specific/linux/kernel/generate-config.pl
@@ -18,6 +18,7 @@ my $debug = $ENV{'DEBUG'};
 my $autoModules = $ENV{'AUTO_MODULES'};
 my $preferBuiltin = $ENV{'PREFER_BUILTIN'};
 my $ignoreConfigErrors = $ENV{'ignoreConfigErrors'};
+my $ignoreMissingN = $ENV{'ignoreMissingN'};
 my $buildRoot = $ENV{'BUILD_ROOT'};
 my $makeFlags = $ENV{'MAKE_FLAGS'};
 $SIG{PIPE} = 'IGNORE';
@@ -175,7 +176,15 @@ my $ret = 0;
 foreach my $name (sort (keys %answers)) {
     my $f = $requiredAnswers{$name} && $ignoreConfigErrors ne "1"
         ? sub { warn "error: " . $_[0]; $ret = -1; } : sub { warn "warning: " . $_[0]; };
-    &$f("unused option: $name\n") unless defined $config{$name};
+    unless (defined $config{$name}) {
+        # kconfig omits symbols whose dependencies are unmet, so they never
+        # appear in .config and are effectively disabled. When IGNORE_MISSING_N
+        # is set, treat a wanted-'n' answer for such an absent option as
+        # satisfied instead of reporting it as unused.
+        next if ($ignoreMissingN // "0") eq "1" && $answers{$name} eq "n";
+        &$f("unused option: $name\n");
+        next;
+    }
     &$f("option not set correctly: $name (wanted '$answers{$name}', got '$config{$name}')\n")
         if $config{$name} && $config{$name} ne $answers{$name};
 }
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5790a2daeec7..01d92d1dedb7 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -76,6 +76,10 @@ lib.makeOverridable (
     # optionally be compressed with gzip or bzip2.
     kernelPatches ? [ ],
     ignoreConfigErrors ? !(stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64),
+    # When enabled, do not error on configured 'n' options that are absent from
+    # the generated .config because their Kconfig dependencies are unmet (such
+    # options are effectively disabled already).
+    ignoreMissingN ? false,
     extraMeta ? { },
     extraPassthru ? { },
 
@@ -176,7 +180,7 @@ lib.makeOverridable (
 
       env = {
         RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
-        inherit ignoreConfigErrors;
+        inherit ignoreConfigErrors ignoreMissingN;
       };
 
       makeFlags = import ./common-flags.nix {

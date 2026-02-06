From: "Tristan Mc Leay" <tristan@cassowary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub: add setting keepBootedSystemEntry
Date: Fri, 06 Feb 2026 06:34:50 +0000
Message-ID: <487542.patch.247eb7dcebf5@nixpkgs.nixlore.dev>
In-Reply-To: <487542@nixpkgs.nixlore.dev>
References: <487542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487542/commits/247eb7dcebf53e6a2a88dc9709bf13a6a98fe9d2
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option ensures that the currently booted system will be included in
the list of grub menu items, even if the system has been rebuilt more
than configurationLimit times or the system profile link has been
removed. This is useful because any subsequent profile may be
non-bootable.
---
 nixos/modules/system/boot/loader/grub/grub.nix  | 15 +++++++++++++++
 .../system/boot/loader/grub/install-grub.pl     | 17 +++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 042fd63cd254..72ecd45403da 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -104,6 +104,7 @@ let
           extraEntriesBeforeNixOS
           extraPrepareConfig
           configurationLimit
+          keepBootedSystemEntry
           copyKernels
           default
           fsIdentifier
@@ -641,6 +642,20 @@ in
         '';
       };
 
+      keepBootedSystemEntry = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to include the currently booted system (from `/run/booted-system`) as a
+          in the GRUB menu. This ensures that a system known to have booted successfully is
+          always available as a fallback even if it is not included within
+          `boot.loader.grub.configurationLimit` generations or if the system profile
+          link has been removed by a command line `sudo nixos-collect-garbage -d`.
+          (`/run/booted-system` has a separate GC root so it will normally stay around until
+          at least the next successful boot.)
+        '';
+      };
+
       copyKernels = mkOption {
         default = false;
         type = types.bool;
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f5ae844da21f..7c0d041ce2bc 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -74,6 +74,7 @@ my $entryOptions = get("entryOptions");
 my $subEntryOptions = get("subEntryOptions");
 my $backgroundColor = get("backgroundColor");
 my $configurationLimit = int(get("configurationLimit"));
+my $keepBootedSystemEntry = get("keepBootedSystemEntry") eq "true";
 my $copyKernels = get("copyKernels") eq "true";
 my $timeout = int(get("timeout"));
 my $timeoutStyle = get("timeoutStyle");
@@ -566,6 +567,17 @@ $conf .= "$extraEntries\n" if $extraEntriesBeforeNixOS;
 
 addGeneration("@distroName@", "", $defaultConfig, $entryOptions, 1);
 
+if ($keepBootedSystemEntry && -e "/run/booted-system") {
+    my $link = "/run/booted-system";
+    if (! -e "$link/nixos-version") {
+        warn "skipping unrecognized booted system ‘$link’\n";
+    } else {
+      my $date = strftime("%F", localtime(lstat($link)->mtime));
+      my $version = readFile("$link/nixos-version");
+      addGeneration("@distroName@ - Last Booted", " (booted $date - $version)", $link, $entryOptions, 0);
+    }
+}
+
 $conf .= "$extraEntries\n" unless $extraEntriesBeforeNixOS;
 
 my $grubBootPath = $grubBoot->path;
@@ -593,10 +605,7 @@ sub addProfile {
             next;
         }
         my $date = strftime("%F", localtime(lstat($link)->mtime));
-        my $version =
-            -e "$link/nixos-version"
-            ? readFile("$link/nixos-version")
-            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
+        my $version = readFile("$link/nixos-version");
         addGeneration("@distroName@ - Configuration " . nrFromGen($link), " ($date - $version)", $link, $subEntryOptions, 0);
     }
 

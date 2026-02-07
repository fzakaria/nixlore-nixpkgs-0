From: "Tristan Mc Leay" <tristan@cassowary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grub: add setting keepBootedSystemEntry
Date: Sat, 07 Feb 2026 09:29:50 +0000
Message-ID: <487895.patch.4ef3dbb810e8@nixpkgs.nixlore.dev>
In-Reply-To: <487895@nixpkgs.nixlore.dev>
References: <487895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487895/commits/4ef3dbb810e8b756ada3b70151cd57c044bf25da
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
 nixos/modules/system/boot/loader/grub/grub.nix  | 16 ++++++++++++++++
 .../system/boot/loader/grub/install-grub.pl     | 17 +++++++++++++----
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index 042fd63cd254..46e94f8d2898 100644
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
@@ -641,6 +642,21 @@ in
         '';
       };
 
+      keepBootedSystemEntry = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether to include the currently booted system (from `/run/booted-system`) as an
+          item in the GRUB menu. This ensures that a system known to have
+          booted successfully is always available as a fallback even if it is
+          not included within `boot.loader.grub.configurationLimit` generations
+          or if the system profile link has been removed by a command line
+          `sudo nixos-collect-garbage -d`.  (`/run/booted-system` has a
+          separate GC root so it will normally stay around until
+          at least the next successful boot.)
+        '';
+      };
+
       copyKernels = mkOption {
         default = false;
         type = types.bool;
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f61c91f02db8..7c1dd4c8ff6f 100644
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
 

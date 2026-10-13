From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zoneminder: enable and add logrotate configuration
Date: Tue, 13 Oct 2026 21:05:50 +0000
Message-ID: <573770.patch.509bccfcd132@nixpkgs.nixlore.dev>
In-Reply-To: <573770@nixpkgs.nixlore.dev>
References: <573770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573770/commits/509bccfcd132b7d7c96d08e60dc7894559c8156b
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZoneMinder is one of a few programs that log to log files in addition to
syslog/journal (for more important messages). It also logs relatively
heavily; over time, unrotated log files can grow to over 1 GB in size.

Thus, a logrotate config is necessary to avoid this situation. Add one
based on upstream's configuration, which is shipped in upstream binary
packages.
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/misc/zoneminder.nix        | 15 +++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2f59613ac859..da3dd033687e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -525,6 +525,8 @@ The above example can be migrated via the following structured code block:
 
 - `zoneminder` has been updated to 1.38.x release. See [upstream release note](https://github.com/ZoneMinder/zoneminder/releases/tag/1.38.0). While database migration should happen automatically, it's recommended that you make a backup of the database before upgrading your system.
 
+- The `zoneminder` module now includes a logrotate config to help preventing log files growing too large.
+
 - The latest available version of Nextcloud is v34 (available as `pkgs.nextcloud34`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
   - If `system.stateVersion` is >=26.11, `pkgs.nextcloud34` will be installed by default.
diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index fc886a859da1..2f901a27f071 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -333,6 +333,21 @@ in
           };
         };
       };
+
+      logrotate = {
+        enable = true;
+        settings."/var/log/zoneminder/*.log" = {
+          # https://github.com/ZoneMinder/zoneminder/blob/master/misc/logrotate.conf.in
+          missingok = true;
+          notifempty = true;
+          delaycompress = true;
+          compress = true;
+          sharedscripts = true;
+          postrotate = ''
+            ${pkgs.zoneminder}/bin/zmpkg.pl logrot 2>/dev/null >/dev/null || true
+          '';
+        };
+      };
     };
 
     systemd.services = {

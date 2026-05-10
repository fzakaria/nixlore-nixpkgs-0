From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 08:16:00 +0000
Message-ID: <518616.patch.e6cf219eb95c@nixpkgs.nixlore.dev>
In-Reply-To: <518616@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616/commits/e6cf219eb95c03bd714bc1e1bfd40eca95f699ca
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qBittorrent treats any non-empty on-disk config at first launch as an
upgrade from pre-4.3 and writes legacy values from its changedDefaults[]
table — currently just QueueingSystemEnabled, silently re-enabling
torrent queueing.

Pre-seed the key with the current default via recursiveUpdate so
qBittorrent's hasKey check skips its legacy override.

Fixes #516998
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../modules/services/torrent/qbittorrent.nix  |  19 ++-
 nixos/tests/qbittorrent.nix                   | 108 +++++++++++++++++-
 3 files changed, 126 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d53f1f20930..9d73350c1184 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -23,6 +23,8 @@
   no longer sets `programs.pqos-wrapper.enable = true`
   as the corresponding module has been deleted.
 
+- `services.qbittorrent`: when `serverConfig` is non-empty, the module now pre-seeds `BitTorrent/Session/QueueingSystemEnabled = false` to match qBittorrent's documented default. Previously, writing any `serverConfig` caused qBittorrent to misclassify the install as an upgrade from a pre-4.3 version and inject the historical default (`true`), enabling torrent queueing silently. Users of `serverConfig` that currently haven't set `QueueingSystemEnabled` must set `serverConfig.BitTorrent.Session.QueueingSystemEnabled = true` to retain the historical default after upgrading. Users that don't use `serverConfig` or have already set `QueueingSystemEnabled` are not impacted.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 8c17fafc74b5..d3557af5ca7b 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -21,6 +21,7 @@ let
     collect
     mapAttrsRecursive
     optionals
+    recursiveUpdate
     ;
   inherit (lib.types)
     str
@@ -53,7 +54,17 @@ let
       else
         mkKeyValueDefault { } sep k v;
   };
-  configFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);
+  # Mirror of upstream qBittorrent's changedDefaults[] table:
+  # https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp
+  # Currently contains only QueueingSystemEnabled. If upstream adds entries,
+  # this seed needs to be expanded to match.
+  # Context: https://github.com/NixOS/nixpkgs/issues/516998
+  legacyDefaultsSeed = {
+    BitTorrent.Session.QueueingSystemEnabled = false;
+  };
+  configFile = pkgs.writeText "qBittorrent.conf" (
+    gendeepINI (recursiveUpdate legacyDefaultsSeed cfg.serverConfig)
+  );
 in
 {
   options.services.qbittorrent = {
@@ -116,6 +127,12 @@ in
         }
         ];
         ```
+
+        ::: {.note}
+        When this option is non-empty, the module pre-seeds `BitTorrent/Session/QueueingSystemEnabled = false` to match qBittorrent's documented default.
+        Without the seed, qBittorrent misclassifies the install as an upgrade from a pre-4.3 version and injects the historical default (`true`), enabling torrent queueing silently.
+        To opt back in to queueing, set `serverConfig.BitTorrent.Session.QueueingSystemEnabled = true` explicitly.
+        :::
       '';
       example = literalExpression ''
         {
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index 8b322af746da..3da8c9ec7a12 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -108,16 +108,120 @@
 
 
       # A randomly generated password is printed in the service log when no
-      # password it set
+      # password it set. qBittorrent regenerates this password on every
+      # service start, so journalctl can have multiple matching lines —
+      # take the most recent.
       def get_temp_pass(machine):
           _, password = machine.execute(
               "journalctl -u qbittorrent.service |\
               grep 'The WebUI administrator password was not set.' |\
-              awk '{ print $NF }' | tr -d '\n'"
+              awk 'END { print $NF }' | tr -d '\n'"
           )
           return password
 
 
+      # Parse a Qt-style INI conf file into a flat dict of full keys to
+      # values. Qt joins the section header (e.g. [BitTorrent]) with each
+      # in-section key using backslashes, so 'Session\QueueingSystemEnabled'
+      # under '[BitTorrent]' is conceptually
+      # 'BitTorrent\Session\QueueingSystemEnabled' — which is what
+      # qBittorrent's source uses internally and what the differential test
+      # below operates on.
+      def parse_ini(conf):
+          result = {}
+          section = ""
+          for line in conf.splitlines():
+              line = line.strip()
+              if not line or line.startswith((";", "#")):
+                  continue
+              if line.startswith("[") and line.endswith("]"):
+                  section = line[1:-1]
+              elif "=" in line:
+                  key, _, value = line.partition("=")
+                  full_key = f"{section}\\{key}" if section else key
+                  result[full_key] = value
+          return result
+
+
+      # Differential test for https://github.com/NixOS/nixpkgs/issues/516998.
+      #
+      # The bug: qBittorrent treats any non-empty on-disk config at first
+      # launch as an upgrade from a pre-4.3 install and writes the legacy
+      # values from its `changedDefaults[]` table for any keys not already
+      # present. Since the NixOS module's ExecStartPre writes the conf
+      # before qBittorrent's first launch whenever `serverConfig` is
+      # non-empty, every such install hits this.
+      #
+      # The fix: the module pre-seeds each `changedDefaults[]` entry's
+      # current default into the generated config, so qBittorrent sees
+      # them as already-present and leaves them alone.
+      #
+      # The invariant: `changedDefaults[]` entries are written in BOTH the
+      # firstTimeUser=true (fresh) and the upgrade() (seeded) paths via
+      # `handleChangedDefaults`. With the fix in place, both paths produce
+      # the same values for each entry. Without the fix, the seeded path
+      # writes the legacy value while fresh writes the current — so any
+      # new upstream `changedDefaults[]` entry the module's seed misses
+      # surfaces as a value mismatch on a shared key, no enumeration
+      # required.
+      #
+      # Keys written by the upgrade()-only migration logic appear only in
+      # seeded (since fresh skips upgrade() entirely) — those are not
+      # bug-class, so we don't check "extra in seeded".
+      with subtest("legacy default mode is blocked when serverConfig is non-empty"):
+          # Wait for each qBit to finish initializing (signaled by its WebUI
+          # port opening) and then stop the service. Qt's QSettings only
+          # flushes to disk on a periodic timer or on shutdown, so stopping
+          # the service is the deterministic way to get a settled conf —
+          # SIGTERM triggers `~Application`, which syncs QSettings.
+          conf_path = "/var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf"
+          simple.wait_for_open_port(8080)
+          declarative.wait_for_open_port(8181)
+          simple.succeed("systemctl stop qbittorrent.service")
+          declarative.succeed("systemctl stop qbittorrent.service")
+
+          fresh = parse_ini(simple.succeed(f"cat {conf_path}"))
+          seeded = parse_ini(declarative.succeed(f"cat {conf_path}"))
+
+          # Keys whose values qBittorrent randomizes at first launch.
+          # Each instance picks independently, so fresh and seeded
+          # legitimately differ here.
+          volatile_keys = {
+              "BitTorrent\\Session\\Port",
+              "BitTorrent\\Session\\SSL\\Port",
+          }
+          # Keys declarative.serverConfig sets explicitly. fresh has qBit's
+          # defaults for these (or doesn't have them at all); seeded has the
+          # user-supplied values.
+          explicit_keys = {
+              "Preferences\\WebUI\\Username",
+              "Preferences\\WebUI\\Password_PBKDF2",
+              "Preferences\\WebUI\\Port",
+          }
+          value_mismatches = sorted(
+              (k, fresh[k], seeded[k])
+              for k in (set(fresh) & set(seeded)) - volatile_keys - explicit_keys
+              if fresh[k] != seeded[k]
+          )
+
+          if value_mismatches:
+              lines = ["Seeded install has values differing from fresh install on keys handleChangedDefaults touches in both paths."]
+              lines += [""]
+              lines += [f"  {k}: fresh={fv!r}, seeded={sv!r}" for k, fv, sv in value_mismatches]
+              lines += [""]
+              lines += [
+                  "qBittorrent's legacy default mode likely injected an entry from changedDefaults[] that the module's legacyDefaultsSeed doesn't cover.",
+                  "Mirror the new entry in modules/services/torrent/qbittorrent.nix:",
+                  "https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp",
+              ]
+              raise AssertionError("\n".join(lines))
+
+          # Restart both services so the existing subtests below can run
+          # against a live qBittorrent.
+          simple.succeed("systemctl start qbittorrent.service")
+          declarative.succeed("systemctl start qbittorrent.service")
+
+
       # Non declarative tests
 
       with subtest("webui works with all default settings"):

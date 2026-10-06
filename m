From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/freshrss: add internalHostAllowlist option
Date: Tue, 06 Oct 2026 22:23:07 +0000
Message-ID: <571089.patch.a98d896c03bd@nixpkgs.nixlore.dev>
In-Reply-To: <571089@nixpkgs.nixlore.dev>
References: <571089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571089/commits/a98d896c03bdc8f07b6207626f5bf0f4710f670d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreshRSS 1.30.0 blocks fetching feeds from local and private networks
by default. Expose the INTERNAL_HOST_ALLOWLIST environment variable as
an option, so that it is set for both the php-fpm pool and the feed
updater.

Resolves #571043

Assisted-by: claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  3 +++
 nixos/modules/services/web-apps/freshrss.nix  | 22 +++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e853143ae804..b5ab2eb52f65 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -154,6 +154,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
+  Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
+
 - `services.autobrr.secretFile` has been removed, as autobrr no longer uses a session secret since version 1.82.0. Remove the option from your configuration.
 
 - Artalk has been updated to 2.10.0. Its default configuration and data
diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 8231fd8218f5..dee163f95a8e 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -19,6 +19,9 @@ let
   }
   // lib.optionalAttrs (cfg.extensions != [ ]) {
     THIRDPARTY_EXTENSIONS_PATH = "${extension-env}/share/freshrss";
+  }
+  // lib.optionalAttrs (cfg.internalHostAllowlist != [ ]) {
+    INTERNAL_HOST_ALLOWLIST = concatStringsSep " " cfg.internalHostAllowlist;
   };
 in
 {
@@ -57,6 +60,25 @@ in
       description = "Additional extensions to be used.";
     };
 
+    internalHostAllowlist = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "rss-bridge.lan:80"
+        "192.168.1.0/24"
+        "127.0.0.1:8080"
+      ];
+      description = ''
+        Hosts on local and private networks that FreshRSS fetches feeds from.
+
+        FreshRSS blocks requests to local and private networks, such as `127.0.0.1`, by default.
+        Each entry is a `host:port` pair, a network in CIDR notation
+        (`0.0.0.0/0` for any IPv4, `::/0` for any IPv6 address) or `*` for all hosts (unsafe).
+
+        This list overrides the allowlist set in the web UI.
+      '';
+    };
+
     defaultUser = mkOption {
       type = types.str;
       default = "admin";

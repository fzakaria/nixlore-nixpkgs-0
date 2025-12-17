From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/doc: document changes to Prometheus module
Date: Wed, 17 Dec 2025 18:34:37 +0000
Message-ID: <471743.patch.62bdc11b57b1@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743/commits/62bdc11b57b19c8ddaaf21cf9ef632ac7058bd6a
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2611.section.md | 17 +++++++++++++++++
 .../services/monitoring/prometheus/exporters.md |  2 +-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e30c213f0bc0..c31288c35457 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -203,6 +203,23 @@
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
+- `services.prometheus` is now configured using the `settings` option,
+  instead of the now deprecated `globalConfig`, `scrapeConfigs` options.
+  This `settings` option will be converted into a YAML file as-is.
+  This makes it possible to use any Prometheus parameter
+  without having to use the `configText` option.
+
+  To migrate, follow the evaluation warnings,
+  and replace `globalConfig` by `settings.global`,
+  `scrapeConfigs` by `settings.scrape_configs`, etc.
+
+  To migrate your `rules` configuration,
+  extract your rules to a separate file or use `pkgs.writeText`,
+  then set `settings.rule_files = [ ./your/new/rules.yml ]`.
+
+  Note that rules are now installed
+  whether the Prometheus service is in agent mode or not.
+
 - `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
 
 - `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
index f0bff8154291..7ac553bc0ea9 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.md
+++ b/nixos/modules/services/monitoring/prometheus/exporters.md
@@ -40,7 +40,7 @@ Prometheus can now be configured to consume the metrics produced by the exporter
   services.prometheus = {
     # ...
 
-    scrapeConfigs = [
+    settings.scrape_configs = [
       {
         job_name = "node";
         static_configs = [

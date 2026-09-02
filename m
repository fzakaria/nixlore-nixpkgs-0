From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wordpress: auto migrate database
Date: Wed, 02 Sep 2026 10:47:12 +0000
Message-ID: <559092.patch.3df7f5b1d388@nixpkgs.nixlore.dev>
In-Reply-To: <559092@nixpkgs.nixlore.dev>
References: <559092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559092/commits/3df7f5b1d388e019e01cd837fac95983030c5b01
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/services/web-apps/wordpress.nix | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d8f5a489908f..3e5d224e5a3f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -356,6 +356,8 @@
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
+- The Wordpress module now supports auto database migrations using wp-cli, which gets triggered after every package version update.
+
 - `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
 
 - `services.nginx.virtualHosts.<name>.locations.<name>` gained a new `useGrpcErrorPages` option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 6f44a7e84653..43119592e972 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -555,7 +555,33 @@ in
             before = [ "phpfpm-wordpress-${hostName}.service" ];
             after = optional cfg.database.createLocally "mysql.service";
             script = secretsScript (stateDir hostName);
+            serviceConfig = {
+              Type = "oneshot";
+              User = user;
+              Group = webserver.group;
+            };
+          })
+        ) eachSite)
 
+        (mapAttrs' (
+          hostName: cfg:
+          (nameValuePair "wordpress-migrate-database-${hostName}" {
+            wantedBy = [ "multi-user.target" ];
+            after = [
+              "phpfpm-wordpress-${hostName}.service"
+            ]
+            ++ optional cfg.database.createLocally "mysql.service";
+            script = ''
+              # Auto migrate database after version update
+              versionFile="${stateDir hostName}/src-version"
+              version=$(cat "$versionFile" 2>/dev/null || echo 0)
+              if [[ $version != 0 && $version != ${cfg.package.version} ]]; then
+                echo "Executing database migration"
+                ${lib.getExe pkgs.wp-cli} --path="${cfg.finalPackage}/share/wordpress" \
+                  --skip-plugins --skip-themes core update-db
+              fi
+              echo ${cfg.package.version} > "$versionFile"
+            '';
             serviceConfig = {
               Type = "oneshot";
               User = user;

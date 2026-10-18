From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] php82: remove
Date: Sun, 18 Oct 2026 21:40:53 +0000
Message-ID: <575757.patch.48ac17acefa3@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/48ac17acefa33ef1cb155c04a8581d91f34a940a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.php.net/supported-versions.php
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 pkgs/development/interpreters/php/default.nix     | 4 ----
 pkgs/top-level/aliases.nix                        | 3 +++
 pkgs/top-level/all-packages.nix                   | 3 ---
 4 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index be7352ab3625..92bb6ce2da03 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -513,6 +513,8 @@ The above example can be migrated via the following structured code block:
 
 - The Wordpress module now supports auto database migrations using wp-cli, which gets triggered after every package version update.
 
+- PHP 8.2 (`pkgs.php82`) has been removed since it has reached its end of life.
+
 - `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
 
 - `services.nginx.virtualHosts.<name>.locations.<name>` gained a new `useGrpcErrorPages` option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 1e9a96c61473..223edd87419a 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -70,10 +70,6 @@ let
     );
 in
 {
-  php82 = mkPhp {
-    version = "8.2.34";
-    hash = "sha256-BGfWOoGQFoEdNf0U9zR2SBOrFJdQN5eQY0KUxyPNdWI=";
-  };
   php83 = mkPhp {
     version = "8.3.35";
     hash = "sha256-4nnZ7JDZvKuQDRRoFuWxHT6JJLgOK6NsfX2ufXHcvy0=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 40c8a0b0232e..fa0f752e5f4d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2101,6 +2101,9 @@ mapAliases {
   php81 = throw "php81 is EOL"; # Added 2025-10-04
   php81Extensions = throw "php81 is EOL"; # Added 2025-10-04
   php81Packages = throw "php81 is EOL"; # Added 2025-10-04
+  php82 = throw "php82 is EOL"; # Added 2026-10-18
+  php82Extensions = throw "php82 is EOL"; # Added 2026-10-18
+  php82Packages = throw "php82 is EOL"; # Added 2026-10-18
   pianotrans = throw "'pianotrans' has been removed because its dependency 'piano-transcription-inference' was unmaintained"; # Added 2026-08-13
   picom-next = throw "'picom-next' has been renamed to/replaced by 'picom'"; # Converted to throw 2025-10-27
   pidgin-carbons = throw "'pidgin-carbons' has been renamed to/replaced by 'pidginPackages.pidgin-carbons'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c22c64f708b..7d0d133b24e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4400,7 +4400,6 @@ with pkgs;
 
   # Import PHP interpreters
   inherit (callPackage ./../development/interpreters/php { })
-    php82
     php83
     php84
     php85
@@ -4408,8 +4407,6 @@ with pkgs;
     ;
 
   # PHP Extensions and Packages
-  php82Extensions = recurseIntoAttrs php82.extensions;
-  php82Packages = recurseIntoAttrs php82.packages;
 
   php83Extensions = recurseIntoAttrs php83.extensions;
   php83Packages = recurseIntoAttrs php83.packages;

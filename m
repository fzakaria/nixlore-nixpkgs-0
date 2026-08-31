From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haste-server: drop
Date: Mon, 31 Aug 2026 21:29:56 +0000
Message-ID: <558563.patch.084f066cde0d@nixpkgs.nixlore.dev>
In-Reply-To: <558563@nixpkgs.nixlore.dev>
References: <558563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558563/commits/084f066cde0d44291392f79e725641463df43edd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2205.section.md   |  2 +-
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/rename.nix                      |  4 +
 nixos/modules/services/editors/haste.nix      | 91 -------------------
 nixos/tests/all-tests.nix                     |  1 -
 nixos/tests/haste-server.nix                  | 25 -----
 pkgs/by-name/ha/haste-server/package.nix      | 41 ---------
 pkgs/top-level/aliases.nix                    |  1 +
 9 files changed, 8 insertions(+), 160 deletions(-)
 delete mode 100644 nixos/modules/services/editors/haste.nix
 delete mode 100644 nixos/tests/haste-server.nix
 delete mode 100644 pkgs/by-name/ha/haste-server/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 2f156b38d339..3d608eda2bdf 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -89,7 +89,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [Grafana Mimir](https://grafana.com/oss/mimir/), an open source, horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. Available as [services.mimir](#opt-services.mimir.enable).
 
-- [Haste](https://hastebin.com/about.md), a pastebin written in node.js. Available as [services.haste](#opt-services.haste-server.enable).
+- [Haste](https://hastebin.com/about.md), a pastebin written in node.js. Available as `services.haste`.
 
 - [headscale](https://github.com/juanfont/headscale), an Open Source implementation of the [Tailscale](https://tailscale.io) Control Server. Available as [services.headscale](#opt-services.headscale.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index eac7f3dce372..15d7262ec0f6 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -446,6 +446,8 @@
 
   Switching an existing installation to `pkgs.flarum_2` upgrades its database in place, which can't be undone. Back up the database first, and make sure every installed extension has a release for Flarum 2.
 
+- `services.haste-server` has been removed because the `haste-server` package was dropped from Nixpkgs because the upstream was deleted.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 06dafe409f6b..86e99d554530 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -663,7 +663,6 @@
   ./services/display-managers/regreet.nix
   ./services/display-managers/sddm.nix
   ./services/editors/emacs.nix
-  ./services/editors/haste.nix
   ./services/editors/infinoted.nix
   ./services/finance/libeufin/bank.nix
   ./services/finance/libeufin/module.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 8a9dc7bd473a..d30697450639 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -265,6 +265,10 @@ in
         See <https://grafana.com/docs/alloy/latest/set-up/migrate/> or <https://docs.fluentbit.io/manual/data-pipeline/outputs/loki>.
       ''
     )
+    (mkRemovedOptionModule [
+      "services"
+      "haste-server"
+    ] "The `services.haste-server` module has been removed because the upstream project was deleted.")
     (mkRemovedOptionModule [ "services" "homeassistant-satellite" ]
       "The `services.homeassistant-satellite` module has been replaced by `services.wyoming-satellite`."
     )
diff --git a/nixos/modules/services/editors/haste.nix b/nixos/modules/services/editors/haste.nix
deleted file mode 100644
index 9bedb81736e5..000000000000
--- a/nixos/modules/services/editors/haste.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  pkg = pkgs.haste-server;
-  cfg = config.services.haste-server;
-
-  format = pkgs.formats.json { };
-in
-{
-  options.services.haste-server = {
-    enable = lib.mkEnableOption "haste-server";
-    openFirewall = lib.mkEnableOption "firewall passthrough for haste-server";
-
-    settings = lib.mkOption {
-      description = ''
-        Configuration for haste-server.
-        For documentation see [project readme](https://github.com/toptal/haste-server#settings)
-      '';
-      type = format.type;
-    };
-  };
-
-  config = lib.mkIf (cfg.enable) {
-    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall) [ cfg.settings.port ];
-
-    services.haste-server = {
-      settings = {
-        host = lib.mkDefault "::";
-        port = lib.mkDefault 7777;
-
-        keyLength = lib.mkDefault 10;
-        maxLength = lib.mkDefault 400000;
-
-        staticMaxAge = lib.mkDefault 86400;
-        recompressStaticAssets = lib.mkDefault false;
-
-        logging = lib.mkDefault [
-          {
-            level = "verbose";
-            type = "Console";
-            colorize = true;
-          }
-        ];
-
-        keyGenerator = lib.mkDefault {
-          type = "phonetic";
-        };
-
-        rateLimits = {
-          categories = {
-            normal = {
-              totalRequests = lib.mkDefault 500;
-              every = lib.mkDefault 60000;
-            };
-          };
-        };
-
-        storage = lib.mkDefault {
-          type = "file";
-        };
-
-        documents = {
-          about = lib.mkDefault "${pkg}/share/haste-server/about.md";
-        };
-      };
-    };
-
-    systemd.services.haste-server = {
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "network.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        User = "haste-server";
-        DynamicUser = true;
-        StateDirectory = "haste-server";
-        WorkingDirectory = "/var/lib/haste-server";
-        ExecStart = "${pkg}/bin/haste-server ${format.generate "config.json" cfg.settings}";
-      };
-
-      path = with pkgs; [
-        pkg
-        coreutils
-      ];
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 38c82878339c..cc2f04fc7375 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -824,7 +824,6 @@ in
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
   harmonia-gc = runTest ./harmonia-gc.nix;
-  haste-server = runTest ./haste-server.nix;
   hbase2 = runTest {
     imports = [ ./hbase.nix ];
     _module.args.getPackage = pkgs: pkgs.hbase2;
diff --git a/nixos/tests/haste-server.nix b/nixos/tests/haste-server.nix
deleted file mode 100644
index 758e5f9dcae8..000000000000
--- a/nixos/tests/haste-server.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ pkgs, lib, ... }:
-{
-  name = "haste-server";
-  meta.maintainers = with lib.maintainers; [ mkg20001 ];
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      environment.systemPackages = with pkgs; [
-        curl
-        jq
-      ];
-
-      services.haste-server = {
-        enable = true;
-      };
-    };
-
-  testScript = ''
-    machine.wait_for_unit("haste-server")
-    machine.wait_until_succeeds("curl -s localhost:7777")
-    machine.succeed('curl -s -X POST http://localhost:7777/documents -d "Hello World!" > bla')
-    machine.succeed('curl http://localhost:7777/raw/$(cat bla | jq -r .key) | grep "Hello World"')
-  '';
-}
diff --git a/pkgs/by-name/ha/haste-server/package.nix b/pkgs/by-name/ha/haste-server/package.nix
deleted file mode 100644
index 940509399783..000000000000
--- a/pkgs/by-name/ha/haste-server/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  nixosTests,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage {
-  pname = "haste-server";
-  version = "unstable-2023-03-06";
-
-  src = fetchFromGitHub {
-    owner = "toptal";
-    repo = "haste-server";
-    rev = "b52b394bad909ddf151073987671e843540d91d6";
-    hash = "sha256-AVoz5MY5gNxQrHtDMPbQ85IjmHii1v6C2OXpEQj9zC8=";
-  };
-
-  npmDepsHash = "sha256-FEuqKbblAts0WTnGI9H9bRBOwPvkahltra1zl3sMPJs=";
-
-  dontNpmBuild = true;
-
-  postInstall = ''
-    install -Dt "$out/share/haste-server" about.md
-    rm -rf "$out/lib/node_modules/haste/node_modules/.bin/"
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) haste-server;
-    };
-  };
-
-  meta = {
-    description = "Open source pastebin written in Node.js";
-    homepage = "https://github.com/toptal/haste-server";
-    license = lib.licenses.mit;
-    mainProgram = "haste-server";
-    maintainers = with lib.maintainers; [ mkg20001 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9758c963b573..8a379825c493 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1196,6 +1196,7 @@ mapAliases {
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   hasmail = throw "'hasmail' has been removed, as the GTK 2 project is no longer maintained upstream."; # Added 2026-05-22
+  haste-server = throw "'haste-server' has been removed because the upstream repository was deleted."; # Added 2026-08-31
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16

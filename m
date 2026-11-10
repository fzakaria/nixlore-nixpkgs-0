From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elasticsearch: 7 -> 8
Date: Tue, 10 Nov 2026 14:24:03 +0000
Message-ID: <586141.patch.14daae2c2acb@nixpkgs.nixlore.dev>
In-Reply-To: <586141@nixpkgs.nixlore.dev>
References: <586141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586141/commits/14daae2c2acb6e6334ca834c559ecdded995309c
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elasticsearch 7 reached end of life on 2026-01-15.

The 7.17 plugin set stays available as elasticsearch7Plugins. On 8,
ingest-attachment, repository-s3 and repository-gcs are part of
Elasticsearch itself, and search-guard has no release matching 8.19.24.

The NixOS module only sets gateway.auto_import_dangling_indices on 7,
as the setting was removed in 8. On 8, it disables security unless
xpack.security.enabled is set in extraConf, keeping the previous
behaviour and preventing the security auto-configuration from
interfering with the generated elasticsearch.yml.

Assisted-by: Claude Code:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  4 +++-
 .../modules/services/search/elasticsearch.nix |  6 ++++-
 nixos/tests/elk.nix                           |  2 +-
 pkgs/servers/search/elasticsearch/plugins.nix | 23 ++++++++++++++++++-
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/all-packages.nix               |  3 ++-
 6 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index bb567a2919fb..91b6c80d134b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -383,7 +383,9 @@
 
 - The postsrsd module now supports integrating with Postfix as a milter. The [](#opt-services.postsrsd.configurePostfix) option has become an enum to reflect the different integration options. Boolean values are deprecated and will be removed in NixOS 27.05. The previous default `true` is equivalent to `socketmap`.
 
-- `zammad` has been updated to v7.2.2 to fix recent security issues. Because this version drops support for `elasticsearch` v7 and since v8 is not available in nixpkgs so far, running Zammad with Elasticsearch currently is not supported. See [#568263](https://github.com/NixOS/nixpkgs/pull/568263) for details.
+- `zammad` has been updated to v7.2.2 to fix recent security issues. Because this version drops support for `elasticsearch` v7, Zammad needs Elasticsearch 8, which is now the default `elasticsearch` package. See [#568263](https://github.com/NixOS/nixpkgs/pull/568263) for details.
+
+- `elasticsearch` now defaults to Elasticsearch 8 (`elasticsearch8`), as Elasticsearch 7 is end of life. Elasticsearch 8 refuses to start on indices that Elasticsearch 6 or earlier created. Before upgrading, reindex or delete these indices on Elasticsearch 7 (`services.elasticsearch.package = pkgs.elasticsearch7;`) and follow the [upgrade guide](https://www.elastic.co/docs/deploy-manage/upgrade/deployment-or-cluster/upgrade-717). Elasticsearch 9 only supports upgrades from Elasticsearch 8. As with Elasticsearch 7, the module disables security unless [](#opt-services.elasticsearch.extraConf) sets `xpack.security.enabled`. Elasticsearch 8 includes the `ingest-attachment`, `repository-s3` and `repository-gcs` plugins, and `search-guard` has no release for it. The Elasticsearch 7 plugins remain available as `elasticsearch7Plugins`.
 
 - The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting `services.mullvad-vpn.package` to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable `services.mullvad-vpn.gui.enable`. The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
 
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 7813f154ecd6..97837206c2b0 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -10,13 +10,17 @@ with lib;
 let
   cfg = config.services.elasticsearch;
 
-  es7 = builtins.compareVersions cfg.package.version "7" >= 0;
+  es7 = lib.versions.major cfg.package.version == "7";
+  es8OrNewer = lib.versionAtLeast cfg.package.version "8";
 
   esConfig = ''
     network.host: ${cfg.listenAddress}
     cluster.name: ${cfg.cluster_name}
     ${lib.optionalString cfg.single_node "discovery.type: single-node"}
     ${lib.optionalString (cfg.single_node && es7) "gateway.auto_import_dangling_indices: true"}
+    ${lib.optionalString (
+      es8OrNewer && !lib.hasInfix "xpack.security.enabled" cfg.extraConf
+    ) "xpack.security.enabled: false"}
 
     http.port: ${toString cfg.port}
     transport.port: ${toString cfg.tcp_port}
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index c46a1f8a7d7c..5d9a9fd1620f 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -1,6 +1,6 @@
 # To run the test on the unfree ELK use the following command:
 # cd path/to/nixpkgs
-# NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.unfree.ELK-7
+# NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.unfree.ELK-8
 
 {
   system ? builtins.currentSystem,
diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index e432fc366296..2b01a4dae3b5 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -10,6 +10,14 @@
 let
   esVersion = elasticsearch.version;
 
+  removedIn8 = {
+    ingest-attachment = "has been merged into Elasticsearch core in 8.0"; # Added 2026-11-10
+    repository-gcs = "has been merged into Elasticsearch core in 8.0"; # Added 2026-11-10
+    repository-s3 = "has been merged into Elasticsearch core in 8.0"; # Added 2026-11-10
+    search-guard = "is not available for Elasticsearch ${esVersion}"; # Added 2026-11-10
+  };
+  isEs8OrNewer = lib.versionAtLeast esVersion "8";
+
   esPlugin =
     a@{
       pluginName,
@@ -39,7 +47,7 @@ let
       }
     );
 in
-{
+lib.flip removeAttrs (lib.optionals isEs8OrNewer (lib.attrNames removedIn8)) {
 
   analysis-icu = esPlugin rec {
     name = "elasticsearch-analysis-icu-${version}";
@@ -50,6 +58,8 @@ in
       hash =
         if version == "7.17.27" then
           "sha256-HGHhcWj+6IWZ9kQCGJD7HmmvwqYV1zjN0tCsEpN4IAA="
+        else if version == "8.19.24" then
+          "sha512-LH39FDXQItfujCUzjyJMeLpd+pu1n/NKZOlPxQEEB5cW0uISFWVEy9OFbLfVnN46YY1WC4/QGMZp2f16Y6SQVg=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -68,6 +78,8 @@ in
       hash =
         if version == "7.17.27" then
           "sha256-j0WXuGmE3bRNBnDx/uWxfWrIUrdatDt52ASj8m3mrVg="
+        else if version == "8.19.24" then
+          "sha512-XAAEDpjo/nT1n7EDLLEFeKhChk1oGfWnwih97vEIL3SqCccVFDwB+wgAaVEo5v7HNiqaMgqmSaBayO3WK2YELQ=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -86,6 +98,8 @@ in
       hash =
         if version == "7.17.27" then
           "sha256-X8b8z9LznJQ24aF9GugRuDz1c9buqT7QGS3jhuDbYBM="
+        else if version == "8.19.24" then
+          "sha512-Lv0zVlk3+nUER/MZf8vK+WMzdSmIlIK/XUB+BIwi3+WhMA3AHjW8fFW89L0HorxBTUamHBU3cAFLm5KgNtVq/A=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -104,6 +118,8 @@ in
       hash =
         if version == "7.17.27" then
           "sha256-0hHHkywdpjKqzZ9vFqQ9B2aLCky17AYzFcSiaz/zGSw="
+        else if version == "8.19.24" then
+          "sha512-NxOH01+l0L3elUlQ26X/zOldoq3BFVZLSCEl0GfsESPnEDeLMJCwtdzD+5ThmtiDcbr4Xu/Q3IPFcnBVKHzH/w=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -122,6 +138,8 @@ in
       hash =
         if version == "7.17.27" then
           "sha256-44p0Pn0mYKR5hWtC8jdaUbh9mbUGiHN9PK98ZT1jQFY="
+        else if version == "8.19.24" then
+          "sha512-jAnQPBWLaw8loB3YVBVE6xmYSSJLDGtKa0kkJnC9XvnPtyAyYEKUYY6UQtX8UybRLCLIH3KWEqAs5PvECp/xRw=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -213,6 +231,9 @@ in
       };
     };
 }
+// lib.optionalAttrs (config.allowAliases && isEs8OrNewer) (
+  lib.mapAttrs (name: reason: throw "elasticsearchPlugins.${name} ${reason}") removedIn8
+)
 // lib.optionalAttrs config.allowAliases {
   analysis-lemmagen = throw "elasticsearchPlugins.analysis-lemmagen has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index be2c4a82576b..7a36aedb59b6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -253,7 +253,6 @@ mapAliases {
 
   # Various to preserve
   autoReconfHook = throw "You meant 'autoreconfHook', with a lowercase 'r'."; # preserve, reason: common typo
-  elasticsearch7Plugins = elasticsearchPlugins; # preserve, reason: until v8
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve, reason: common typo
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
   uclibc = uclibc-ng; # preserve, because uclibc-ng can't be used in config string
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f763fffbec..9a8b60398c11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1877,11 +1877,12 @@ with pkgs;
     util-linux = util-linuxMinimal;
     jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
-  elasticsearch = elasticsearch7;
+  elasticsearch = elasticsearch8;
 
   elasticsearchPlugins = recurseIntoAttrs (
     callPackage ../servers/search/elasticsearch/plugins.nix { }
   );
+  elasticsearch7Plugins = elasticsearchPlugins.override { elasticsearch = elasticsearch7; };
 
   emborg = python3Packages.callPackage ../development/python-modules/emborg { };
 

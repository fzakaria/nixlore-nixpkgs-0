From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickgear: drop
Date: Sun, 13 Sep 2026 21:25:39 +0000
Message-ID: <563010.patch.bb8da5ef37a2@nixpkgs.nixlore.dev>
In-Reply-To: <563010@nixpkgs.nixlore.dev>
References: <563010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563010/commits/bb8da5ef37a2eae4c7c62e3614556e3c9500063c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/misc/ids.nix                    |  4 +-
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/services/misc/sickbeard.nix     | 94 -------------------
 pkgs/by-name/si/sickgear/package.nix          | 53 -----------
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 5 insertions(+), 150 deletions(-)
 delete mode 100644 nixos/modules/services/misc/sickbeard.nix
 delete mode 100644 pkgs/by-name/si/sickgear/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 04470e9ba9b2..1b2d4ce35260 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -238,6 +238,8 @@
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
 
+- `services.sickbeard` has been removed because all remaining compatible forks were removed from Nixpkgs due to security concerns. See [#560697](https://github.com/NixOS/nixpkgs/issues/560697) for details.
+
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
 - `services.pdfding` has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index d216d7ad8e6d..b8c30e07ef00 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -302,7 +302,7 @@ in
       # stanchion = 262; # unused, removed 2020-10-14
       # riak-cs = 263; # unused, removed 2020-10-14
       infinoted = 264;
-      sickbeard = 265;
+      # sickbeard = 265; # unused, removed 2026-09-13
       headphones = 266;
       # couchpotato = 267; # unused, removed 2022-01-01
       # gogs = 268; # unused, removed in 2024-10-12
@@ -629,7 +629,7 @@ in
       # stanchion = 262; # unused, removed 2020-10-14
       # riak-cs = 263; # unused, removed 2020-10-14
       infinoted = 264;
-      sickbeard = 265;
+      # sickbeard = 265; # unused, removed 2026-09-13
       headphones = 266;
       # couchpotato = 267; # unused, removed 2022-01-01
       # gogs = 268; # unused, removed in 2024-10-12
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b29a426cf834..e808c64ecaa7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1002,7 +1002,6 @@
   ./services/misc/serviio.nix
   ./services/misc/shelfmark.nix
   ./services/misc/shoko.nix
-  ./services/misc/sickbeard.nix
   ./services/misc/snapper.nix
   ./services/misc/soft-serve.nix
   ./services/misc/spice-autorandr.nix
diff --git a/nixos/modules/services/misc/sickbeard.nix b/nixos/modules/services/misc/sickbeard.nix
deleted file mode 100644
index 7eaa04d7068e..000000000000
--- a/nixos/modules/services/misc/sickbeard.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  config,
-  lib,
-  options,
-  pkgs,
-  ...
-}:
-let
-
-  name = "sickbeard";
-
-  cfg = config.services.sickbeard;
-  opt = options.services.sickbeard;
-  sickbeard = cfg.package;
-
-in
-{
-
-  ###### interface
-
-  options = {
-    services.sickbeard = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the sickbeard server.";
-      };
-      package = lib.mkPackageOption pkgs "sickbeard" {
-        example = "sickrage";
-        extraDescription = ''
-          Enable `pkgs.sickrage` or `pkgs.sickgear`
-          as an alternative to SickBeard
-        '';
-      };
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/${name}";
-        description = "Path where to store data files.";
-      };
-      configFile = lib.mkOption {
-        type = lib.types.path;
-        default = "${cfg.dataDir}/config.ini";
-        defaultText = lib.literalExpression ''"''${config.${opt.dataDir}}/config.ini"'';
-        description = "Path to config file.";
-      };
-      port = lib.mkOption {
-        type = lib.types.port;
-        default = 8081;
-        description = "Port to bind to.";
-      };
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = name;
-        description = "User to run the service as";
-      };
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = name;
-        description = "Group to run the service as";
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = lib.mkIf cfg.enable {
-
-    users.users = lib.optionalAttrs (cfg.user == name) {
-      ${name} = {
-        uid = config.ids.uids.sickbeard;
-        group = cfg.group;
-        description = "sickbeard user";
-        home = cfg.dataDir;
-        createHome = true;
-      };
-    };
-
-    users.groups = lib.optionalAttrs (cfg.group == name) {
-      ${name}.gid = config.ids.gids.sickbeard;
-    };
-
-    systemd.services.sickbeard = {
-      description = "Sickbeard Server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${sickbeard}/bin/${sickbeard.pname} --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port}";
-      };
-    };
-  };
-}
diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
deleted file mode 100644
index 8a562f604653..000000000000
--- a/pkgs/by-name/si/sickgear/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python3,
-  makeWrapper,
-  libarchive,
-}:
-
-let
-  pythonEnv = python3.withPackages (
-    ps: with ps; [
-      ct3
-      lxml
-    ]
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sickgear";
-  version = "3.36.0";
-
-  src = fetchFromGitHub {
-    owner = "SickGear";
-    repo = "SickGear";
-    tag = "release_${finalAttrs.version}";
-    hash = "sha256-+ih4UHgoyZpg9kpl3ldzaFLzd0UJ6YDrXAhV36jr+hA=";
-  };
-
-  dontBuild = true;
-  doCheck = false;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    pythonEnv
-    libarchive
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin $out/opt/sickgear
-    cp -R {autoProcessTV,gui,lib,sickgear,sickgear.py} $out/opt/sickgear/
-
-    makeWrapper $out/opt/sickgear/sickgear.py $out/bin/sickgear \
-      --suffix PATH : ${lib.makeBinPath [ libarchive ]}
-  '';
-
-  meta = {
-    description = "Most reliable stable TV fork of the great Sick-Beard to fully automate TV enjoyment with innovation";
-    mainProgram = "sickgear";
-    license = lib.licenses.gpl3;
-    homepage = "https://github.com/SickGear/SickGear";
-    maintainers = with lib.maintainers; [ rembo10 ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 97c00cce4d15..ded7ce62aaca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2302,6 +2302,7 @@ mapAliases {
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   shisho = throw "'shisho' has been removed, as it is archived upstream. Consider using 'semgrep', 'opengrep', or 'ast-grep' instead"; # Added 2026-04-28
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
+  sickgear = throw "'sickgear' has been removed from Nixpkgs due to security concerns. See https://github.com/NixOS/nixpkgs/issues/560697 for details."; # Added 2026-09-13
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   sierra-gtk-theme = throw "'sierra-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22

From: "Leni Aniva" <a@leni.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] concourse: merge `executable` with `package`
Date: Thu, 04 Sep 2025 04:55:41 +0000
Message-ID: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052/commits/1b215da7507f3e4922fc469b4c86fd27ff4de117
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/concourse/web.nix  |  33 ++---
 .../concourse/worker.nix                      |  24 ++--
 nixos/tests/concourse.nix                     |  29 ++--
 pkgs/by-name/co/concourse/elm-srcs.nix        |  31 ----
 pkgs/by-name/co/concourse/executable.nix      |  96 -------------
 pkgs/by-name/co/concourse/init.nix            |  14 +-
 pkgs/by-name/co/concourse/package.nix         | 133 +++++++++++++-----
 pkgs/by-name/co/concourse/resource-types.nix  |  34 ++---
 pkgs/by-name/co/concourse/sources.nix         |  18 +++
 pkgs/by-name/co/concourse/update-script.nix   |  23 +--
 10 files changed, 178 insertions(+), 257 deletions(-)
 delete mode 100644 pkgs/by-name/co/concourse/executable.nix
 create mode 100644 pkgs/by-name/co/concourse/sources.nix

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index f34bc3fbbc56..0bdcd5d4caa4 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -11,8 +11,8 @@ in
   meta.maintainers = with lib.maintainers; [ lenianiva ];
 
   options.services.concourse.web = {
-    enable = lib.mkEnableOption "A container-based automation system written in Go. (The web server part)";
-    package = lib.mkPackageOption pkgs [ "concourse" "executable" ] { };
+    enable = lib.mkEnableOption "Concourse web server";
+    package = lib.mkPackageOption pkgs "concourse" { };
     user = lib.mkOption {
       type = lib.types.str;
       default = "concourse";
@@ -35,13 +35,12 @@ in
         description = "Address to reach this `web` node from another `web` node";
       };
       bindPort = lib.mkOption {
-        type = lib.types.int;
+        type = lib.types.port;
         default = 8080;
         description = "Web interface bind port";
       };
       externalUrl = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
+        type = lib.types.str;
         description = "URL visible from the outside accessible by Concourse users";
       };
       apiMaxConns = lib.mkOption {
@@ -63,12 +62,12 @@ in
     postgres = {
       host = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
-        default = "127.0.0.1";
+        default = null;
         description = "Host of postgresql database";
       };
       port = lib.mkOption {
-        type = lib.types.int;
-        default = 5432;
+        type = lib.types.nullOr lib.types.port;
+        default = null;
         description = "Port of postgresql database";
         example = "config.services.postgresql.settings.port";
       };
@@ -100,7 +99,7 @@ in
         description = "TSA binding ip";
       };
       bindPort = lib.mkOption {
-        type = lib.types.nullOr lib.types.int;
+        type = lib.types.nullOr lib.types.port;
         default = 2222;
         description = "TSA binding port";
       };
@@ -115,8 +114,8 @@ in
       };
     };
     args = lib.mkOption {
-      type = lib.types.str;
-      default = "";
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
       description = "Extra options to pass to concourse executable";
     };
     environment = lib.mkOption {
@@ -124,14 +123,8 @@ in
       type = lib.types.attrsOf lib.types.str;
       example = lib.literalExpression ''
         {
-          CONCOURSE_POSTGRES_PORT = toString config.services.postgresql.settings.port;
-          CONCOURSE_POSTGRES_SOCKET = "/var/run/postgresql";
-          CONCOURSE_POSTGRES_HOST=127.0.0.1 # default
-          CONCOURSE_POSTGRES_DATABASE=atc   # default
           CONCOURSE_POSTGRES_USER=my-user
           CONCOURSE_POSTGRES_PASSWORD=my-password
-          CONCOURSE_TSA_HOST_KEY=/etc/concourse/host-key
-          CONCOURSE_TSA_AUTHORIZED_KEYS=/etc/concourse/authorized_worker_keys.pub
         }
       '';
       description = "Concourse web server environment variables [documentation](https://concourse-ci.org/concourse-web.html#web-running)";
@@ -139,7 +132,7 @@ in
     environmentFile = lib.mkOption {
       type = with lib.types; coercedTo path (f: [ f ]) (listOf path);
       default = [ ];
-      example = [ "/root/concourse-web.env" ];
+      example = [ "/run/concourse-web.env" ];
       description = ''
         File to load environment variables
         from. This is helpful for specifying secrets.
@@ -168,7 +161,7 @@ in
           UMask = "0007";
           ConfigurationDirectory = "concourse-web";
           EnvironmentFile = cfg.environmentFile;
-          ExecStart = "${cfg.package}/bin/concourse web ${cfg.args}";
+          ExecStart = "${lib.getExe cfg.package} web ${builtins.concatStringsSep " " cfg.args}";
           Restart = if cfg.autoRestart then "on-failure" else "no";
           RestartSec = 15;
           CapabilityBoundingSet = "";
@@ -204,7 +197,7 @@ in
           CONCOURSE_BACKEND_MAX_CONNS = lib.mapNullable toString cfg.network.backendMaxConns;
           CONCOURSE_CLUSTER_NAME = cfg.network.clusterName;
 
-          CONCOURSE_POSTGRES_PORT = toString cfg.postgres.port;
+          CONCOURSE_POSTGRES_PORT = lib.mapNullable toString cfg.postgres.port;
           CONCOURSE_POSTGRES_SOCKET = cfg.postgres.socket;
           CONCOURSE_POSTGRES_DATABASE = cfg.postgres.database;
           CONCOURSE_POSTGRES_USER = cfg.postgres.user;
diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
index 9f78af6cb79d..5610e1a35e39 100644
--- a/nixos/modules/services/continuous-integration/concourse/worker.nix
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -13,8 +13,8 @@ in
   meta.maintainers = with lib.maintainers; [ lenianiva ];
 
   options.services.concourse.worker = {
-    enable = lib.mkEnableOption "A container-based automation system written in Go. (The worker part)";
-    package = lib.mkPackageOption pkgs [ "concourse" "executable" ] { };
+    enable = lib.mkEnableOption "Concourse worker";
+    package = lib.mkPackageOption pkgs "concourse" { };
     auto-restart = lib.mkOption {
       type = lib.types.bool;
       default = true;
@@ -99,8 +99,8 @@ in
       };
     };
     args = lib.mkOption {
-      type = lib.types.str;
-      default = "";
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
       description = "Extra options to pass to concourse executable";
     };
     environment = lib.mkOption {
@@ -108,7 +108,7 @@ in
       type = lib.types.attrsOf lib.types.str;
       example = lib.literalExpression ''
         {
-          CONCOURSE_CONTAINERD_DNS_SERVER="1.1.1.1,8.8.8.8";
+          CONCOURSE_CONTAINERD_DNS_SERVER = "1.1.1.1,8.8.8.8";
         }
       '';
       description = "Concourse web server environment variables [documentation](https://concourse-ci.org/concourse-worker.html#web-running)";
@@ -144,14 +144,13 @@ in
         # From `containerd`
         ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;
         serviceConfig = {
-          # Worker must be run as root, because it needs to launch containers
-          #WorkingDirectory = cfg.workDir;
           StateDirectory = cfg.workDir;
           StateDirectoryMode = "0777";
-          #UMask = "0007";
           ConfigurationDirectory = "concourse-worker";
           EnvironmentFile = cfg.environmentFile;
-          ExecStart = "${cfg.package.override { withWebUI = false; }}/bin/concourse worker ${cfg.args}";
+          ExecStart = "${
+            cfg.package.override { withWebUI = false; }
+          }/bin/concourse worker ${builtins.concatStringsSep " " cfg.args}";
           Restart = if cfg.auto-restart then "on-failure" else "no";
           RestartSec = 15;
 
@@ -184,9 +183,6 @@ in
           #RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
 
           # Do not filter control groups and system calls since this needs to run a container runtime
-          #ProtectControlGroups = true;
-          #SystemCallArchitectures = "native";
-          #SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
         };
         environment = {
           CONCOURSE_WORK_DIR = cfg.workDir;
@@ -204,14 +200,14 @@ in
           CONCOURSE_RUNTIME = cfg.runtime.type;
           CONCOURSE_RESOURCE_TYPES = lib.defaultTo "${pkgs.concourse.resource-types}" cfg.resourceTypes;
         }
-        // lib.ifEnable useContainerd {
+        // lib.optionalAttrs useContainerd {
           CONCOURSE_CONTAINERD_BIN = lib.defaultTo "${pkgs.containerd}/bin/containerd" cfg.runtime.bin;
           CONCOURSE_CONTAINERD_INIT_BIN = "${pkgs.concourse.init}/init";
           CONCOURSE_CONTAINERD_CONFIG = cfg.runtime.configFile;
           CONCOURSE_CONTAINERD_DNS_SERVER = cfg.runtime.dnsServer;
           CONCOURSE_CONTAINERD_CNI_PLUGINS_DIR = "${pkgs.cni-plugins}/bin";
         }
-        // lib.ifEnable useGuardian {
+        // lib.optionalAttrs useGuardian {
           CONCOURSE_GARDEN_BIN = cfg.runtime.bin;
           CONCOURSE_GARDEN_CONFIG = cfg.runtime.configFile;
           CONCOURSE_GARDEN_DNS_SERVER = cfg.runtime.dnsServer;
diff --git a/nixos/tests/concourse.nix b/nixos/tests/concourse.nix
index 77d4a05bc729..e31053f1e9d0 100644
--- a/nixos/tests/concourse.nix
+++ b/nixos/tests/concourse.nix
@@ -98,7 +98,7 @@ let
   };
 in
 {
-  name = concoursePackage.pname;
+  name = "concourse";
   meta.maintainers = with lib.maintainers; [
     lenianiva
   ];
@@ -121,14 +121,7 @@ in
             group = "staff";
             useDefaultShell = true;
           };
-          groups.staff = {
-            name = "staff";
-            members = [
-              "admin"
-              username
-              "postgres"
-            ];
-          };
+          groups.staff = { };
         };
         services = {
           openssh.enable = true;
@@ -139,10 +132,12 @@ in
               user = username;
             };
             autoRestart = false;
-            network.bindPort = serverPort;
+            network = {
+              externalUrl = "http://${ip.server}:${toString serverPort}";
+              bindPort = serverPort;
+            };
             sessionSigningKey = "${session-signing-key}";
             tsa = {
-              bindIP = "0.0.0.0";
               bindPort = serverTSAPort;
               hostKey = "${tsa-host-key}";
               authorizedKeys = "${worker-key-pub}";
@@ -208,17 +203,8 @@ in
               publicKey = "${tsa-host-key-pub}";
               workerPrivateKey = "${worker-key}";
             };
-            runtime = {
-              type = "containerd";
-              #config = "${guardian-config}";
-            };
             environment = {
-              #CONCOURSE_BIND_IP = "127.0.0.1";
-              #CONCOURSE_BIND_PORT = "9001";
-              #CONCOURSE_GARDEN_EXTERNAL_IP = ip.worker;
               CONCOURSE_CONTAINERD_EXTERNAL_IP = ip.worker;
-              #CONCOURSE_CONTAINERD_DNS_PROXY_ENABLE = "true";
-              #CONCOURSE_CONTAINERD_ALLOW_HOST_ACCESS = "true";
             };
           };
         };
@@ -275,7 +261,6 @@ in
             plan:
             - task: hello-world-task
               config:
-                # Tells Concourse which type of worker this task should run on
                 platform: linux
                 image_resource:
                   type: registry-image
@@ -296,6 +281,7 @@ in
       worker.start()
 
       client.start()
+      client.wait_for_unit("default.target")
 
       # Login to concourse
       client.succeed("fly login --target ${target} --concourse-url http://${ip.server}:${toString serverPort} --username ${ccusername} --password ${ccpassword}")
@@ -311,6 +297,7 @@ in
       server.wait_for_open_port(${toString dockerPort})
       client.succeed("docker push ${image-id}:${image-tag}")
 
+      worker.wait_for_unit("default.target")
       worker.wait_for_unit("concourse-worker")
 
       # Send a task and wait until it succeeds
diff --git a/pkgs/by-name/co/concourse/elm-srcs.nix b/pkgs/by-name/co/concourse/elm-srcs.nix
index b0592e805d63..0856c4bf3e22 100644
--- a/pkgs/by-name/co/concourse/elm-srcs.nix
+++ b/pkgs/by-name/co/concourse/elm-srcs.nix
@@ -1,155 +1,124 @@
 {
-
   "NoRedInk/elm-simple-fuzzy" = {
     sha256 = "17nzrwaax86db0fg6sdiqzsrkmsczdi9q3xmp7i7yinin42b52dq";
     version = "1.0.3";
   };
-
   "elm-community/graph" = {
     sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
     version = "6.0.0";
   };
-
   "elm-community/json-extra" = {
     sha256 = "10phb49jhfb2764zni5aivz59a06mjbggxlpqqza2iwn212h6m6j";
     version = "4.3.0";
   };
-
   "elm-community/list-extra" = {
     sha256 = "02grd0p5hc2gvdy4n723d1s28pm1grn95jrzic6jcgb26qh16vcc";
     version = "8.7.0";
   };
-
   "elm-community/maybe-extra" = {
     sha256 = "185jy9jxx3bqf0xl3rmdxfqqmxzcr084llf32glr6hgl5agshywk";
     version = "5.3.0";
   };
-
   "elm-explorations/benchmark" = {
     sha256 = "1pw199iz8597a66h77f1wqwvd725ccq2qmdb9yglsm630hwnbadl";
     version = "1.0.2";
   };
-
   "elm/browser" = {
     sha256 = "0nagb9ajacxbbg985r4k9h0jadqpp0gp84nm94kcgbr5sf8i9x13";
     version = "1.0.2";
   };
-
   "elm/core" = {
     sha256 = "19w0iisdd66ywjayyga4kv2p1v9rxzqjaxhckp8ni6n8i0fb2dvf";
     version = "1.0.5";
   };
-
   "elm/html" = {
     sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
     version = "1.0.0";
   };
-
   "elm/http" = {
     sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
     version = "1.0.0";
   };
-
   "elm/json" = {
     sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
     version = "1.1.3";
   };
-
   "elm/parser" = {
     sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
     version = "1.1.0";
   };
-
   "elm/svg" = {
     sha256 = "1cwcj73p61q45wqwgqvrvz3aypjyy3fw732xyxdyj6s256hwkn0k";
     version = "1.0.1";
   };
-
   "elm/time" = {
     sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
     version = "1.0.0";
   };
-
   "elm/url" = {
     sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
     version = "1.0.0";
   };
-
   "krisajenkins/remotedata" = {
     sha256 = "0sjrgpsy4aci0h6qndqx70cnfd065hlkh1rxk0lc93z22sdj4knl";
     version = "5.0.0";
   };
-
   "matthewsj/elm-ordering" = {
     sha256 = "1lwd442p7jm5qbr3harmxmfxs3xhmdm72azyy2w37qahmzs917qa";
     version = "2.0.0";
   };
-
   "ryan-haskell/date-format" = {
     sha256 = "18r9h72h3i507snjf5aw099s2ymv2qsr3x3ibnsmap407s98355y";
     version = "1.0.0";
   };
-
   "truqu/elm-base64" = {
     sha256 = "12w68b4idbs2vn0gm0lj354pm745jb7n0fj69408mpvh5r1z4m1b";
     version = "2.0.4";
   };
-
   "vito/elm-ansi" = {
     sha256 = "0991xp852n08xdhqc4sks8f0ryriv0mfx4xmmjsjl77a7s50yin3";
     version = "11.0.0";
   };
-
   "BrianHicks/elm-trend" = {
     sha256 = "05vc6rj9x9ik177r9397f8g3nk8hpl51viikm3pg1ddpl5frx1hr";
     version = "2.1.3";
   };
-
   "avh4/elm-fifo" = {
     sha256 = "1ka0iz2psr75h4qz7hh5z1prclah1nais9aaycaxapfd7inqmrrc";
     version = "1.0.4";
   };
-
   "elm-community/intdict" = {
     sha256 = "09i1fk63gp6sr6kc6ccs8g0kxvqhw5czghi9cl8flizanrgcmva1";
     version = "3.0.0";
   };
-
   "elm/bytes" = {
     sha256 = "02ywbf52akvxclpxwj9n04jydajcbsbcbsnjs53yjc5lwck3abwj";
     version = "1.0.8";
   };
-
   "elm/random" = {
     sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
     version = "1.0.0";
   };
-
   "elm/regex" = {
     sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
     version = "1.0.0";
   };
-
   "elm/virtual-dom" = {
     sha256 = "1yvb8px2z62xd578ag2q0r5hd1vkz9y7dfkx05355iiy1d7jwq4v";
     version = "1.0.3";
   };
-
   "mdgriffith/style-elements" = {
     sha256 = "01c9qdixydg1irwlmccx1m874j320ik4yddjkx3dsmk5pbbf2kdf";
     version = "5.0.2";
   };
-
   "robinheghan/murmur3" = {
     sha256 = "15asmgr2zqh7rkywrg5647rpdqkpzxk02v5qc6ndj60jza3gsmjk";
     version = "1.0.0";
   };
-
   "rtfeldman/elm-iso8601-date-strings" = {
     sha256 = "1ah491kgyicgvy1c9myylqvhzb7ya9kgmn0hcsv23ymvqgaf6b1a";
     version = "1.1.4";
   };
-
   "elm-explorations/test" = {
     sha256 = "10k8ja78zrvkmjx96l99lmngk1d9ix0m1n2rai9x0nw47i4vx8gh";
     version = "2.2.0";
diff --git a/pkgs/by-name/co/concourse/executable.nix b/pkgs/by-name/co/concourse/executable.nix
deleted file mode 100644
index bac735a82061..000000000000
--- a/pkgs/by-name/co/concourse/executable.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  src,
-  version,
-  config,
-  lib,
-  pkgs,
-  stdenv,
-  nodejs,
-  yarn-berry_4,
-  elmPackages,
-  writeScript,
-  buildGo125Module,
-  withWebUI ? true,
-  ...
-}:
-let
-  yarn-berry = yarn-berry_4;
-  buildGoModule = buildGo125Module;
-
-  webui = stdenv.mkDerivation (finalAttrs: {
-    pname = "concourse-webui";
-    inherit version src;
-
-    nativeBuildInputs = [
-      nodejs
-      yarn-berry
-      yarn-berry.yarnBerryConfigHook
-    ];
-
-    env = {
-      PUPPETEER_SKIP_DOWNLOAD = "true";
-    };
-
-    missingHashes = ./missing-hashes.json;
-    offlineCache = yarn-berry.fetchYarnBerryDeps {
-      inherit (finalAttrs) src missingHashes;
-      hash = "sha256-vVfLdJSXfYlWiLXKJ0ywSnBMhpJbFrikfccbX/XJlzU=";
-    };
-
-    postConfigure = elmPackages.fetchElmDeps {
-      elmPackages = import ./elm-srcs.nix;
-      elmVersion = elmPackages.elm.version;
-      registryDat = ./registry.dat;
-    };
-
-    preBuild =
-      let
-        # NOTE the node wrapper is required because yarn 2+ always executes elm as a node script
-        elmWrapperScript = writeScript "elm-wrapper" ''
-          #!/usr/bin/env node
-
-          var child_process = require('child_process');
-          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
-            .on('exit', process.exit);
-        '';
-      in
-      ''
-        cp ${elmWrapperScript} node_modules/elm/bin/elm
-      '';
-
-    buildPhase = ''
-      runHook preBuild
-      yarn run build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r web/public $out
-      runHook postInstall
-    '';
-  });
-in
-
-buildGoModule rec {
-  pname = "concourse-executable";
-  inherit version;
-  vendorHash = "sha256-2busKAFaQYE82XKCAx8BGOMjjs8WzqIxdpz+J45maoc=";
-  inherit src;
-
-  subPackages = [
-    "cmd/concourse"
-  ];
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/concourse/concourse.Version=${version}"
-  ];
-
-  preBuild = lib.optionals withWebUI ''
-    cp -r ${webui}/public web
-  '';
-
-  doCheck = false; # Tests broken
-}
diff --git a/pkgs/by-name/co/concourse/init.nix b/pkgs/by-name/co/concourse/init.nix
index 806d19000d61..512a79db120c 100644
--- a/pkgs/by-name/co/concourse/init.nix
+++ b/pkgs/by-name/co/concourse/init.nix
@@ -1,22 +1,28 @@
 {
   src,
   version,
-  config,
   lib,
-  pkgs,
+  meta,
   stdenv,
   glibc,
-  ...
 }:
 stdenv.mkDerivation {
-  pname = "init";
+  pname = "concourse-init";
   inherit version;
+
   src = "${src}/cmd/init";
+
   buildInputs = [
     glibc.static
   ];
+
   buildPhase = ''
     mkdir -p $out
     gcc -O2 -static -o $out/init init.c
   '';
+
+  meta = meta // {
+    platforms = lib.platforms.linux;
+    description = "Container init executable";
+  };
 }
diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
index 8dcd36a6eaa3..e3dbd9d60809 100644
--- a/pkgs/by-name/co/concourse/package.nix
+++ b/pkgs/by-name/co/concourse/package.nix
@@ -1,33 +1,23 @@
 {
-  pkgs,
-  callPackage,
-  fetchFromGitHub,
   lib,
+  callPackage,
   stdenv,
-  nix-update,
+  nodejs,
+  fetchFromGitHub,
+  yarn-berry_4,
+  elmPackages,
+  writeScript,
+  buildGoModule,
+  postgresql,
   nixosTests,
-  cni-plugins,
+  withWebUI ? true,
 }:
-
 let
-  version = "7.14.1";
-
-  src = fetchFromGitHub {
-    owner = "concourse";
-    repo = "concourse";
-    rev = "v${version}";
-    hash = "sha256-Q+j41QhhibyE+a7iOgMKm2SeXhNV8ek97P014Wje9NQ=";
-  };
-  executable = callPackage ./executable.nix { inherit src version; };
-  resource-types = callPackage ./resource-types.nix { inherit version; };
-  init = callPackage ./init.nix { inherit src version; };
-  updateScript = callPackage ./update-script.nix { inherit version; };
-in
-stdenv.mkDerivation rec {
-  pname = "concourse";
+  version = "7.14.2";
   meta = {
+    mainProgram = "concourse";
     homepage = "https://concourse-ci.org";
-    description = "A container-based automation system written in Go.";
+    description = "Container-based automation system written in Go";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
@@ -35,24 +25,93 @@ stdenv.mkDerivation rec {
       lightquantum
     ];
   };
-  inherit version src;
-
-  dontConfigure = true;
-  dontBuild = true;
-  installPhase = ''
-    mkdir -p $out/bin
-    ln -s ${executable}/bin/concourse $out/bin/
-    ln -s ${cni-plugins}/bin/* $out/bin
-    ln -s ${resource-types} $out/resource-types
+
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "concourse";
+    tag = "v${version}";
+    hash = "sha256-Q+j41QhhibyE+a7iOgMKm2SeXhNV8ek97P014Wje9NQ=";
+  };
+  yarn-berry = yarn-berry_4;
+
+  webui = stdenv.mkDerivation (finalAttrs: {
+    pname = "concourse-webui";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      yarn-berry
+      yarn-berry.yarnBerryConfigHook
+    ];
+
+    env.PUPPETEER_SKIP_DOWNLOAD = true;
+
+    missingHashes = ./missing-hashes.json;
+    offlineCache = yarn-berry.fetchYarnBerryDeps {
+      inherit (finalAttrs) src missingHashes;
+      hash = "sha256-vVfLdJSXfYlWiLXKJ0ywSnBMhpJbFrikfccbX/XJlzU=";
+    };
+
+    postConfigure = elmPackages.fetchElmDeps {
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      registryDat = ./registry.dat;
+    };
+
+    preBuild =
+      let
+        # NOTE the node wrapper is required because yarn 2+ always executes elm as a node script
+        elmWrapperScript = writeScript "elm-wrapper" ''
+          #!/usr/bin/env node
+
+          var child_process = require('child_process');
+          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
+            .on('exit', process.exit);
+        '';
+      in
+      ''
+        cp ${elmWrapperScript} node_modules/elm/bin/elm
+      '';
+
+    buildPhase = ''
+      runHook preBuild
+      yarn run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r web/public $out
+      runHook postInstall
+    '';
+  });
+in
+buildGoModule {
+  pname = "concourse";
+  vendorHash = "sha256-2busKAFaQYE82XKCAx8BGOMjjs8WzqIxdpz+J45maoc=";
+  inherit meta version src;
+
+  subPackages = [
+    "cmd/concourse"
+  ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/concourse/concourse.Version=${version}"
+  ];
+
+  preBuild = lib.optionalString withWebUI ''
+    cp -r ${webui}/public web
   '';
 
+  nativeCheckInputs = [ postgresql ];
+  doCheck = true;
+
   passthru = {
-    inherit
-      executable
-      resource-types
-      init
-      updateScript
-      ;
+    resource-types = callPackage ./resource-types.nix { inherit version meta; };
+    init = callPackage ./init.nix { inherit src version meta; };
+    updateScript = callPackage ./update-script.nix { inherit version; };
 
     tests = nixosTests.concourse;
   };
diff --git a/pkgs/by-name/co/concourse/resource-types.nix b/pkgs/by-name/co/concourse/resource-types.nix
index d67a81a3ed14..5896645f4eec 100644
--- a/pkgs/by-name/co/concourse/resource-types.nix
+++ b/pkgs/by-name/co/concourse/resource-types.nix
@@ -1,40 +1,24 @@
 {
   version,
-  config,
-  lib,
-  pkgs,
   fetchzip,
+  meta,
   stdenv,
-  ...
 }:
 stdenv.mkDerivation {
   pname = "resource-types";
   inherit version;
-  src =
-    fetchzip
-      {
-        aarch64-linux = {
-          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-arm64.tgz";
-          hash = "sha256-BPCg3ZCvtUtuJ1JBXMaozwkjWF0ZoJbV6GMzPWVYqN8=";
-        };
-        x86_64-linux = {
-          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
-          hash = "sha256-lFnBibUj4/53qZe0JZLqzMeirgmyW881kaOBFzVdEzg=";
-        };
-        x86_64-darwin = {
-          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-amd64.tgz";
-          hash = "sha256-x03ALo0wA6jiUtdkktLsnUZIUk1VBJGkhUMLXhvNnlY=";
-        };
-        aarch64-darwin = {
-          url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz";
-          hash = "sha256-IxhgePX9nqVhR24kkVtWECpyiR3UBMJLWNiAzAN4xnU=";
-        };
-      }
-      .${stdenv.hostPlatform.system};
+  src = fetchzip (
+    (import ./sources.nix).${stdenv.hostPlatform.system}
+      or (throw "concourse resource-types are not supported on ${stdenv.hostPlatform.system}")
+  );
   dontConfigure = true;
   dontBuild = true;
   installPhase = ''
     mkdir -p $out
     mv resource-types/* $out/
   '';
+
+  meta = meta // {
+    description = "Resource types for concourse worker";
+  };
 }
diff --git a/pkgs/by-name/co/concourse/sources.nix b/pkgs/by-name/co/concourse/sources.nix
new file mode 100644
index 000000000000..5379029968e3
--- /dev/null
+++ b/pkgs/by-name/co/concourse/sources.nix
@@ -0,0 +1,18 @@
+{
+  aarch64-linux = {
+    url = "https://github.com/concourse/concourse/releases/download/v7.14.2/concourse-7.14.2-linux-arm64.tgz";
+    hash = "sha256-w70es0/a5yG9YdeRHKbm6sb+eNPDY879yhd8PqX96lU=";
+  };
+  x86_64-linux = {
+    url = "https://github.com/concourse/concourse/releases/download/v7.14.2/concourse-7.14.2-linux-amd64.tgz";
+    hash = "sha256-D+Q12WLv/TeQ1j2ycm0mT0eKK5a1ryvtBkbimL7JUzU=";
+  };
+  x86_64-darwin = {
+    url = "https://github.com/concourse/concourse/releases/download/v7.14.2/concourse-7.14.2-darwin-amd64.tgz";
+    hash = "sha256-1rLJ+iKBidaIT7cyf4Ms5IDYhFkYusPv4RvNSe8F1xI=";
+  };
+  aarch64-darwin = {
+    url = "https://github.com/concourse/concourse/releases/download/v7.14.2/concourse-7.14.2-darwin-arm64.tgz";
+    hash = "sha256-SwTGsLyXjsDW1+NdVCOVnUu1t0M0v+Gtsk6L1aoi6mE=";
+  };
+}
diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
index f54091b042ba..e0692b91822c 100644
--- a/pkgs/by-name/co/concourse/update-script.nix
+++ b/pkgs/by-name/co/concourse/update-script.nix
@@ -1,18 +1,23 @@
 {
   version,
-  config,
   lib,
-  pkgs,
   nix-update,
   elm2nix,
   nixfmt,
   writeShellScript,
   jq,
-  ...
 }:
 
 writeShellScript "update-concourse" ''
   set -eu -o pipefail
+  export PATH=${
+    lib.makeBinPath [
+      jq
+      nix-update
+      elm2nix
+      nixfmt
+    ]
+  }:$PATH
 
   declare -A targets=(
     [x86_64-linux]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz
@@ -21,11 +26,11 @@ writeShellScript "update-concourse" ''
     [aarch64-darwin]=https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-darwin-arm64.tgz
   )
 
-  printf "version-map = {\n"
+  printf "{\n"
   for target in "''${!targets[@]}"; do
     url=''${targets[$target]}
     prefetch=$(nix --extra-experimental-features nix-command store prefetch-file --unpack --json --hash-type sha256 $url)
-    hash=$(${jq}/bin/jq -r '.hash' <<< "$prefetch")
+    hash=$(jq -r '.hash' <<< "$prefetch")
     printf "  $target = {\n"
     printf "    url = \"$url\";\n"
     printf "    hash = \"$hash\";\n"
@@ -34,13 +39,13 @@ writeShellScript "update-concourse" ''
   printf "};\n"
 
   # Update version, src and npm deps
-  ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH"
+  nix-update "$UPDATE_NIX_ATTR_PATH"
 
   # Update elm deps
   cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/web/elm/elm.json" elm.json
   trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
-  ${lib.getExe elm2nix} convert > pkgs/by-name/co/concourse/elm-srcs.nix
-  ${lib.getExe nixfmt} pkgs/by-name/co/concourse/elm-srcs.nix
-  ${lib.getExe elm2nix} snapshot
+  elm2nix convert > pkgs/by-name/co/concourse/elm-srcs.nix
+  nixfmt pkgs/by-name/co/concourse/elm-srcs.nix
+  elm2nix snapshot
   cp registry.dat pkgs/by-name/co/concourse/registry.dat
 ''

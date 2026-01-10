From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove unused let in definitions
Date: Sat, 10 Jan 2026 20:14:37 +0000
Message-ID: <478796.patch.36566fd9509b@nixpkgs.nixlore.dev>
In-Reply-To: <478796@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796/commits/36566fd9509b8510a7e74806aaaca6c60059b547
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix                                 |  1 -
 lib/meta.nix                                  |  1 -
 lib/tests/misc.nix                            |  1 -
 nixos/modules/config/console.nix              | 13 -----
 nixos/modules/config/lix-remote-build.nix     |  6 --
 nixos/modules/hardware/network/b43.nix        |  2 +-
 nixos/modules/hardware/printers.nix           |  1 -
 nixos/modules/programs/fish.nix               | 15 -----
 nixos/modules/programs/steam.nix              |  1 -
 nixos/modules/security/acme/default.nix       |  1 -
 nixos/modules/security/apparmor/profiles.nix  |  2 +-
 .../services/audio/music-assistant.nix        |  1 -
 nixos/modules/services/audio/navidrome.nix    |  2 +-
 .../modules/services/audio/networkaudiod.nix  |  2 +-
 .../modules/services/cluster/hadoop/hbase.nix |  2 +-
 .../modules/services/databases/influxdb2.nix  |  6 +-
 .../modules/services/databases/postgresql.nix | 14 +----
 .../services/desktops/pipewire/pipewire.nix   |  1 -
 nixos/modules/services/games/teeworlds.nix    |  1 -
 nixos/modules/services/hardware/keyd.nix      |  2 +-
 .../home-automation/home-assistant.nix        |  1 -
 nixos/modules/services/logging/logstash.nix   |  2 +-
 nixos/modules/services/mail/schleuder.nix     |  2 +-
 nixos/modules/services/matrix/pantalaimon.nix |  1 -
 nixos/modules/services/misc/moonraker.nix     |  2 +-
 nixos/modules/services/misc/tabby.nix         |  2 +-
 nixos/modules/services/monitoring/grafana.nix |  1 -
 .../monitoring/prometheus/exporters/ipmi.nix  |  2 +-
 .../prometheus/exporters/klipper.nix          |  2 +-
 .../prometheus/exporters/php-fpm.nix          |  2 +-
 nixos/modules/services/networking/biboumi.nix |  1 -
 .../services/networking/birdwatcher.nix       |  2 +-
 nixos/modules/services/networking/bitlbee.nix |  1 -
 .../modules/services/networking/libreswan.nix |  3 -
 nixos/modules/services/networking/nncp.nix    |  3 +-
 .../services/networking/pdns-recursor.nix     |  9 ---
 .../modules/services/networking/quicktun.nix  |  1 -
 .../services/networking/sabnzbd/default.nix   |  5 --
 .../networking/scion/scion-ip-gateway.nix     |  2 +-
 .../services/search/opensearch-dashboards.nix |  1 -
 .../services/torrent/torrentstream.nix        |  2 +-
 .../modules/services/video/go2rtc/default.nix |  1 -
 nixos/modules/services/web-apps/movim.nix     |  6 +-
 .../modules/services/web-apps/szurubooru.nix  |  2 +-
 .../web-servers/lighttpd/collectd.nix         |  1 -
 nixos/tests/calibre-web.nix                   |  2 +-
 nixos/tests/cassandra.nix                     |  2 +-
 nixos/tests/common/auto.nix                   |  2 +-
 nixos/tests/dublin-traceroute.nix             | 12 +---
 nixos/tests/gitlab/gitlab.nix                 |  4 +-
 nixos/tests/google-oslogin/server.nix         |  1 -
 nixos/tests/intune.nix                        |  2 +-
 nixos/tests/libuiohook.nix                    |  2 +-
 nixos/tests/lomiri-camera-app.nix             |  3 +-
 nixos/tests/matrix/dendrite.nix               |  1 -
 nixos/tests/matter-server.nix                 |  2 +-
 nixos/tests/nats.nix                          |  2 +-
 nixos/tests/nebula/reload.nix                 |  1 -
 nixos/tests/nixops/default.nix                |  2 +-
 .../nixops/legacy/base-configuration.nix      |  1 -
 nixos/tests/pgbackrest/sftp.nix               |  2 +-
 nixos/tests/sftpgo.nix                        |  6 +-
 nixos/tests/signal-desktop.nix                |  2 +-
 nixos/tests/tinc/default.nix                  |  2 -
 .../editors/android-studio/linux.nix          |  2 +-
 .../elisp-packages/elpa-devel-packages.nix    |  5 --
 .../applications/editors/sublime/3/common.nix |  5 +-
 .../graphics/gimp/plugins/default.nix         |  1 -
 .../networking/browsers/chromium/common.nix   | 12 ----
 .../networking/cluster/helm/wrapper.nix       |  3 -
 .../bintools-wrapper/default.nix              |  1 -
 pkgs/build-support/cc-wrapper/default.nix     |  5 +-
 pkgs/build-support/docker/examples.nix        |  1 -
 .../dotnet/build-dotnet-module/default.nix    |  1 -
 .../fetchrepoproject/default.nix              |  2 -
 pkgs/build-support/fetchtorrent/tests.nix     | 19 -------
 pkgs/build-support/fetchurl/default.nix       |  1 -
 pkgs/build-support/nix-gitignore/default.nix  |  3 -
 .../node/import-npm-lock/default.nix          |  1 -
 .../pkg-config-wrapper/default.nix            |  2 +-
 pkgs/build-support/release/default.nix        |  1 -
 pkgs/build-support/rocq/extra-lib-common.nix  |  1 -
 .../build-rust-crate/test/brotli-crates.nix   | 15 +----
 .../trivial-builders/default.nix              |  3 -
 pkgs/build-support/writers/data.nix           |  7 ---
 pkgs/build-support/writers/test.nix           |  1 -
 pkgs/by-name/ap/apkeditor/package.nix         |  2 +-
 pkgs/by-name/as/astc-encoder/package.nix      |  3 -
 pkgs/by-name/br/breseq/tests/breseq.nix       |  4 --
 pkgs/by-name/br/breseq/tests/gdtools.nix      |  4 --
 pkgs/by-name/ce/celestegame/celeste.nix       |  2 +-
 pkgs/by-name/ce/celestegame/package.nix       |  2 +-
 pkgs/by-name/ch/chez-racket/package.nix       |  1 -
 pkgs/by-name/di/discord/package.nix           |  2 -
 pkgs/by-name/dp/dprint/plugins/default.nix    |  1 -
 pkgs/by-name/hc/hci/package.nix               |  2 -
 pkgs/by-name/hd/hdf5/package.nix              |  2 +-
 pkgs/by-name/hp/hplip/package.nix             |  7 ---
 pkgs/by-name/ki/kicad/package.nix             |  5 --
 .../kn/knockoutcitylauncher/package.nix       |  2 +-
 pkgs/by-name/lu/lugaru/package.nix            |  1 -
 pkgs/by-name/ma/magma/package.nix             |  2 +-
 pkgs/by-name/me/mesa_glu/package.nix          |  2 +-
 pkgs/by-name/mk/mkl/package.nix               |  2 +-
 pkgs/by-name/mo/mobilizon/mix.nix             |  1 -
 pkgs/by-name/on/onnxruntime/package.nix       |  2 +-
 pkgs/by-name/op/openboard/package.nix         |  1 -
 pkgs/by-name/or/orbstack/package.nix          |  1 -
 pkgs/by-name/os/osmo-hnbgw/package.nix        |  4 --
 pkgs/by-name/os/osmo-hnodeb/package.nix       |  4 --
 pkgs/by-name/os/osmo-iuh/package.nix          |  4 --
 .../ov/OVMF-cloud-hypervisor/package.nix      |  5 --
 .../pa/packer/extra/mk-packer-plugin.nix      |  4 +-
 .../pe/perf_data_converter/package.nix        |  2 +-
 pkgs/by-name/pi/pixieditor/package.nix        |  2 -
 pkgs/by-name/pu/purescm/package.nix           |  2 -
 pkgs/by-name/pw/pwgen-secure/package.nix      |  2 +-
 pkgs/by-name/ra/ratchet/tests.nix             |  2 +-
 pkgs/by-name/sk/sketchybar/package.nix        |  3 -
 pkgs/by-name/so/solo5/package.nix             |  9 +--
 pkgs/by-name/su/suitesparse/package.nix       |  2 +-
 pkgs/by-name/te/teller/package.nix            |  2 +-
 pkgs/by-name/uc/ucc/package.nix               |  1 -
 pkgs/by-name/ve/vesta-viewer/package.nix      | 18 ------
 pkgs/by-name/ze/zenn-cli/package.nix          |  2 +-
 pkgs/by-name/zf/zfp/package.nix               |  2 +-
 pkgs/desktops/xfce/mkXfceDerivation.nix       |  1 -
 .../beam-modules/build-erlang-mk.nix          |  1 -
 .../compilers/crystal/build-package.nix       |  2 -
 .../compilers/dotnet/source/combine-deps.nix  |  3 -
 .../compilers/dotnet/source/default.nix       |  4 +-
 .../compilers/dotnet/source/stage0.nix        |  2 +-
 pkgs/development/compilers/gcc/all.nix        |  2 +-
 .../development/compilers/gcc/common/meta.nix |  2 -
 .../compilers/gcc/patches/default.nix         |  2 +-
 .../compilers/gerbil/gerbil-support.nix       |  1 -
 .../compilers/ghc/common-hadrian.nix          |  2 +-
 .../llvm/common/compiler-rt/default.nix       |  2 +-
 pkgs/development/compilers/ocaml/generic.nix  |  1 -
 .../swift/by-name/sw/swiftpm2nix/support.nix  |  5 +-
 .../cuda-modules/packages/gdrcopy.nix         |  1 -
 .../haskell-modules/configuration-common.nix  |  2 +-
 .../haskell-modules/configuration-darwin.nix  |  2 +-
 .../configuration-ghc-9.10.x.nix              |  6 --
 .../configuration-ghc-9.16.x.nix              |  5 --
 .../configuration-ghc-9.4.x.nix               |  2 +-
 .../configuration-ghc-9.8.x.nix               |  7 ---
 .../configuration-ghcjs-9.x.nix               |  4 --
 .../haskell-modules/generic-builder.nix       |  1 -
 .../interpreters/dhall/build-dhall-url.nix    |  4 --
 .../python/mk-python-derivation.nix           |  2 -
 .../libraries/aspell/dictionaries.nix         | 56 -------------------
 .../libraries/gtksourceview/4.x.nix           |  2 +-
 pkgs/development/libraries/opencv/4.x.nix     |  2 +-
 pkgs/development/lisp-modules/nix-cl.nix      | 27 ---------
 pkgs/development/lisp-modules/packages.nix    |  9 ---
 pkgs/development/lua-modules/lib.nix          |  1 -
 .../misc/resholve/cpython-2.7/default.nix     |  1 -
 .../mobile/androidenv/examples/shell.nix      |  7 +--
 .../python-modules/argostranslate/default.nix |  2 +-
 .../python-modules/jaxlib/default.nix         |  2 +-
 .../python-modules/pixelmatch/default.nix     |  3 +-
 .../python-modules/polars/default.nix         |  3 +-
 .../python-modules/torch/source/default.nix   |  2 -
 .../python-modules/warp-lang/default.nix      |  1 -
 .../rocq-modules/TypedExtraction/default.nix  |  3 +-
 pkgs/development/web/nodejs/nodejs.nix        |  1 -
 .../darwin/by-name/io/iosSdkPkgs/package.nix  |  2 -
 .../linux/firmware/ath9k/default.nix          |  1 -
 .../linux/hid-fanatecff/default.nix           |  2 +-
 pkgs/os-specific/linux/kernel/build.nix       |  1 -
 pkgs/os-specific/linux/kernel/generic.nix     | 12 +---
 .../linux/minimal-bootstrap/glibc/default.nix |  7 ---
 .../tinycc/bootstrappable.nix                 |  7 ---
 .../libconfig/test/comprehensive/default.nix  |  4 --
 pkgs/servers/search/elasticsearch/plugins.nix |  2 +-
 pkgs/stdenv/cygwin/make-bootstrap-tools.nix   |  2 +-
 pkgs/test/buildenv.nix                        |  8 ---
 pkgs/test/cc-wrapper/hardening.nix            |  2 +-
 pkgs/test/overriding.nix                      | 28 ----------
 .../allow-broken-predicate-match/default.nix  |  2 +-
 .../package-management/akku/overrides.nix     |  3 +-
 pkgs/tools/system/nvtop/default.nix           |  5 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |  6 --
 184 files changed, 91 insertions(+), 587 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 8d9ec38b9a28..d8a8c791a9d4 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -9,7 +9,6 @@ let
     id
     min
     seq
-    warn
     ;
   inherit (lib.attrsets) mapAttrs attrNames attrValues;
 in
diff --git a/lib/meta.nix b/lib/meta.nix
index c87b2d735489..f124651ebbca 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -9,7 +9,6 @@ let
   inherit (lib)
     matchAttrs
     any
-    all
     isDerivation
     getBin
     ;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..364d1c5799d1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -57,7 +57,6 @@ let
     foldlAttrs
     foldr
     functionArgs
-    genAttrs
     generators
     genList
     getExe
diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 194b8d68bae5..aec4cc63bf16 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -10,19 +10,6 @@ let
 
   makeColor = i: lib.concatMapStringsSep "," (x: "0x" + lib.substring (2 * i) 2 x);
 
-  isUnicode = config.i18n.defaultCharset == "UTF-8" || cfg.useXkbConfig;
-
-  optimizedKeymap =
-    pkgs.runCommand "keymap"
-      {
-        nativeBuildInputs = [ pkgs.buildPackages.kbd ];
-        LOADKEYS_KEYMAP_PATH = "${consoleEnv pkgs.kbd}/share/keymaps/**";
-        preferLocalBuild = true;
-      }
-      ''
-        loadkeys -b ${lib.optionalString isUnicode "-u"} "${cfg.keyMap}" > $out
-      '';
-
   # Sadly, systemd-vconsole-setup doesn't support binary keymaps.
   vconsoleConf =
     withFont:
diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
index 76f785617978..91ddfcc8f818 100644
--- a/nixos/modules/config/lix-remote-build.nix
+++ b/nixos/modules/config/lix-remote-build.nix
@@ -15,16 +15,10 @@
 let
   inherit (lib)
     any
-    concatMapStrings
     concatStringsSep
-    filter
-    getVersion
     mkIf
     mkOption
-    optional
-    optionalString
     types
-    versionAtLeast
     ;
 
   cfg = config.lix;
diff --git a/nixos/modules/hardware/network/b43.nix b/nixos/modules/hardware/network/b43.nix
index 4ced90c29772..e41d64ea970e 100644
--- a/nixos/modules/hardware/network/b43.nix
+++ b/nixos/modules/hardware/network/b43.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  kernelVersion = config.boot.kernelPackages.kernel.version;
+
 in
 
 {
diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 7af7db9e3630..80cf4645a8f0 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -8,7 +8,6 @@ let
   cfg = config.hardware.printers;
 
   inherit (lib)
-    concatLines
     escapeShellArg
     mkOption
     ;
diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index e0814bdeac3b..3ef4c376fa26 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -19,21 +19,6 @@ let
     )
   );
 
-  fishFunctions = lib.mapAttrs' (
-    name: value: {
-      name = "fish/functions/${name}.fish";
-      value.source =
-        let
-          body = if lib.isPath value then lib.readFile value else value;
-        in
-        indentFishFile "${name}.fish" ''
-          function ${name}
-            ${lib.strings.removeSuffix "\n" body}
-          end
-        '';
-    }
-  );
-
   envShellInit = pkgs.writeText "shellInit" cfge.shellInit;
   envLoginShellInit = pkgs.writeText "loginShellInit" cfge.loginShellInit;
   envInteractiveShellInit = pkgs.writeText "interactiveShellInit" cfge.interactiveShellInit;
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 7f03504f9ad3..76779ced8f3b 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -7,7 +7,6 @@
 
 let
   cfg = config.programs.steam;
-  gamescopeCfg = config.programs.gamescope;
 
   extraCompatPaths = lib.makeSearchPathOutput "steamcompattool" "" cfg.extraCompatPackages;
 
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index e6e58d4a06ef..74544eea539c 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -213,7 +213,6 @@ let
     let
       acmeServer = data.server;
       useDns = data.dnsProvider != null;
-      destPath = "/var/lib/acme/${cert}";
 
       # Minica and lego have a "feature" which replaces * with _. We need
       # to make this substitution to reference the output files from both programs.
diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
index 8df70dfaa456..11b21ec91fe2 100644
--- a/nixos/modules/security/apparmor/profiles.nix
+++ b/nixos/modules/security/apparmor/profiles.nix
@@ -1,6 +1,6 @@
 { config, pkgs, ... }:
 let
-  apparmor = config.security.apparmor;
+
 in
 {
   config.security.apparmor.packages = [ pkgs.apparmor-profiles ];
diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
index bd94175bad85..2f077f526abb 100644
--- a/nixos/modules/services/audio/music-assistant.nix
+++ b/nixos/modules/services/audio/music-assistant.nix
@@ -12,7 +12,6 @@ let
     mkEnableOption
     mkOption
     mkPackageOption
-    mkDefault
     types
     ;
 
diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 90140e1ad274..3b14acb2729c 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -166,7 +166,7 @@ in
 
   config =
     let
-      inherit (lib) mkIf optional getExe;
+      inherit (lib) mkIf optional;
       WorkingDirectory = "/var/lib/navidrome";
 
       settingsFile = settingsFormat.generate "navidrome.json" cfg.settings;
diff --git a/nixos/modules/services/audio/networkaudiod.nix b/nixos/modules/services/audio/networkaudiod.nix
index 3f2842f63ceb..c438a25777a8 100644
--- a/nixos/modules/services/audio/networkaudiod.nix
+++ b/nixos/modules/services/audio/networkaudiod.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  name = "networkaudiod";
+
   cfg = config.services.networkaudiod;
 in
 {
diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index 4e84b6ee189d..fad6da969c03 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -6,7 +6,7 @@
 }:
 let
   cfg = config.services.hadoop;
-  hadoopConf = "${import ./conf.nix { inherit cfg pkgs lib; }}/";
+
   mkIfNotNull = x: lib.mkIf (x != null) x;
   # generic hbase role options
   hbaseRoleOption =
diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index b079287e014e..e16f7211e9d8 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -29,7 +29,6 @@ let
     optional
     subtractLists
     types
-    unique
     ;
 
   format = pkgs.formats.json { };
@@ -164,7 +163,7 @@ let
             types.submodule (
               bucketSubmod:
               let
-                bucket = bucketSubmod.config._module.args.name;
+
               in
               {
                 options = {
@@ -389,8 +388,7 @@ in
             types.submodule (
               userSubmod:
               let
-                user = userSubmod.config._module.args.name;
-                org = userSubmod.config.org;
+
               in
               {
                 options = {
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 83f43cd7e797..dbf740a7e289 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -8,7 +8,6 @@
 let
   inherit (lib)
     any
-    attrValues
     concatMapStrings
     concatStringsSep
     const
@@ -30,7 +29,6 @@ let
     mkIf
     mkMerge
     mkOption
-    mkPackageOption
     mkRemovedOptionModule
     mkRenamedOptionModule
     optionalString
@@ -38,7 +36,6 @@ let
     sortProperties
     types
     versionAtLeast
-    warn
     ;
 
   cfg = config.services.postgresql;
@@ -645,16 +642,7 @@ in
     services.postgresql.package =
       let
         mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
-        mkWarn =
-          ver:
-          warn ''
-            The postgresql package is not pinned and selected automatically by
-            `system.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
-            oldest postgresql version available and thus the next that will be
-            removed when EOL on the next stable cycle.
-
-            See also https://endoflife.date/postgresql
-          '';
+
         base =
           # XXX Don't forget to keep `defaultText` of `services.postgresql.package` up to date!
           if versionAtLeast config.system.stateVersion "26.11" then
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 951e2e4a29c9..eddbb3a49bee 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -17,7 +17,6 @@ let
     nameValuePair
     ;
   inherit (lib.lists)
-    elem
     flatten
     optional
     optionals
diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
index 5f69e99ddfc4..17ef9244dc7f 100644
--- a/nixos/modules/services/games/teeworlds.nix
+++ b/nixos/modules/services/games/teeworlds.nix
@@ -6,7 +6,6 @@
 }:
 let
   cfg = config.services.teeworlds;
-  register = cfg.register;
 
   bool = b: if b != null && b then "1" else "0";
   optionalSetting = s: setting: lib.optionalString (s != null) "${setting} ${s}";
diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index 0fbdfe2087eb..23ac3634d2be 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -8,7 +8,7 @@ let
   inherit (lib) types;
   inherit (lib.attrsets) mapAttrs' mapAttrsToList nameValuePair;
   inherit (lib.generators) toINI;
-  inherit (lib.modules) mkDefault mkIf mkRemovedOptionModule;
+  inherit (lib.modules) mkDefault mkIf;
   inherit (lib.options) literalExpression mkEnableOption mkOption;
   inherit (lib.strings) concatStringsSep;
 
diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 173d50b76c66..abe3ba517b48 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -33,7 +33,6 @@ let
     mkMerge
     mkOption
     mkRemovedOptionModule
-    mkRenamedOptionModule
     optionals
     optionalString
     recursiveUpdate
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 1bf3e6f81eaa..c3796966d211 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -6,7 +6,7 @@
 }:
 let
   cfg = config.services.logstash;
-  ops = lib.optionalString;
+
   verbosityFlag = "--log.level " + cfg.logLevel;
 
   logstashConf = pkgs.writeText "logstash.conf" ''
diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
index 0697eb4407d1..e70a05fda278 100644
--- a/nixos/modules/services/mail/schleuder.nix
+++ b/nixos/modules/services/mail/schleuder.nix
@@ -9,7 +9,7 @@ let
   settingsFormat = pkgs.formats.yaml { };
   postfixMap =
     entries: lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} ${value}") entries);
-  writePostfixMap = name: entries: pkgs.writeText name (postfixMap entries);
+
   configScript = pkgs.writeScript "schleuder-cfg" ''
     #!${pkgs.runtimeShell}
     set -exuo pipefail
diff --git a/nixos/modules/services/matrix/pantalaimon.nix b/nixos/modules/services/matrix/pantalaimon.nix
index edab3dbf39e4..1982d834746b 100644
--- a/nixos/modules/services/matrix/pantalaimon.nix
+++ b/nixos/modules/services/matrix/pantalaimon.nix
@@ -5,7 +5,6 @@
   ...
 }:
 let
-  cfg = config.services.pantalaimon-headless;
 
   iniFmt = pkgs.formats.ini { };
 
diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 639f9798a627..c00d0e7b57bf 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -8,7 +8,7 @@
 let
   cfg = config.services.moonraker;
   pkg = cfg.package;
-  opt = options.services.moonraker;
+
   format = pkgs.formats.ini {
     # https://github.com/NixOS/nixpkgs/pull/121613#issuecomment-885241996
     listToValue =
diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 8b9cbcfb9832..993d569b53bb 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -8,7 +8,7 @@ let
   inherit (lib) types mkRemovedOptionModule;
 
   cfg = config.services.tabby;
-  format = pkgs.formats.toml { };
+
   tabbyPackage = cfg.package.override {
     inherit (cfg) acceleration;
   };
diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 8cc904869e24..b6cbaeb42c58 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -129,7 +129,6 @@ let
       '';
 
   # Get a submodule without any embedded metadata:
-  _filter = x: removeAttrs x [ "_module" ];
 
   # https://grafana.com/docs/grafana/latest/administration/provisioning/#datasources
   grafanaTypes.datasourceConfig = types.submodule {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
index 57ee1e9b2a21..23a1dea30e0f 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.ipmi";
+
   cfg = config.services.prometheus.exporters.ipmi;
   inherit (lib)
     mkOption
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
index 398a0729c70d..2afdc328652b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
@@ -15,7 +15,7 @@ let
     concatStringsSep
     optionalString
     ;
-  moonraker = config.services.moonraker;
+
 in
 {
   port = 9101;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix b/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
index e93ccf50ac6d..45b4dde8f58c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.php-fpm";
+
   cfg = config.services.prometheus.exporters.php-fpm;
 in
 {
diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index a8318aff59b1..93b60ce8abe7 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -7,7 +7,6 @@
 }:
 let
   cfg = config.services.biboumi;
-  inherit (config.environment) etc;
   rootDir = "/run/biboumi/mnt-root";
   stateDir = "/var/lib/biboumi";
   settingsFile = pkgs.writeText "biboumi.cfg" (
diff --git a/nixos/modules/services/networking/birdwatcher.nix b/nixos/modules/services/networking/birdwatcher.nix
index a136b4d08abb..3ef189429dd4 100644
--- a/nixos/modules/services/networking/birdwatcher.nix
+++ b/nixos/modules/services/networking/birdwatcher.nix
@@ -78,7 +78,7 @@ in
 
   config =
     let
-      flagsStr = lib.escapeShellArgs cfg.flags;
+
     in
     lib.mkIf cfg.enable {
       environment.etc."birdwatcher/birdwatcher.conf".source = pkgs.writeTextFile {
diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
index 3ba7916dc8d5..b6cdbfc058e5 100644
--- a/nixos/modules/services/networking/bitlbee.nix
+++ b/nixos/modules/services/networking/bitlbee.nix
@@ -7,7 +7,6 @@
 let
 
   cfg = config.services.bitlbee;
-  bitlbeeUid = config.ids.uids.bitlbee;
 
   bitlbeePkg = pkgs.bitlbee.override {
     enableLibPurple = cfg.libpurple_plugins != [ ];
diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index aaff6678b220..d1dce0e3fa87 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -8,9 +8,6 @@ let
 
   cfg = config.services.libreswan;
 
-  libexec = "${pkgs.libreswan}/libexec/ipsec";
-  ipsec = "${pkgs.libreswan}/sbin/ipsec";
-
   trim =
     chars: str:
     let
diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
index 5ea42905d86a..be24d0f7676a 100644
--- a/nixos/modules/services/networking/nncp.nix
+++ b/nixos/modules/services/networking/nncp.nix
@@ -11,8 +11,7 @@ let
   programCfg = config.programs.nncp;
   callerCfg = config.services.nncp.caller;
   daemonCfg = config.services.nncp.daemon;
-  settingsFormat = pkgs.formats.json { };
-  jsonCfgFile = settingsFormat.generate "nncp.json" programCfg.settings;
+
   pkg = programCfg.package;
 in
 {
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 76d5dc51a829..c6c8702b705e 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -11,15 +11,6 @@ let
   cfg = config.services.pdns-recursor;
 
   oneOrMore = type: with types; either type (listOf type);
-  valueType =
-    with types;
-    oneOf [
-      int
-      str
-      bool
-      path
-    ];
-  configType = with types; attrsOf (nullOr (oneOrMore valueType));
 
   serialize =
     val:
diff --git a/nixos/modules/services/networking/quicktun.nix b/nixos/modules/services/networking/quicktun.nix
index c5f833ef7e29..814de81597a8 100644
--- a/nixos/modules/services/networking/quicktun.nix
+++ b/nixos/modules/services/networking/quicktun.nix
@@ -9,7 +9,6 @@
 let
   inherit (lib) mkOption types mkIf;
 
-  opt = options.services.quicktun;
   cfg = config.services.quicktun;
 in
 {
diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index 3775ba680758..8ed6ed75a038 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -15,11 +15,6 @@ let
     literalExpression
     types
     ;
-  inherit (lib.generators)
-    mkKeyValueDefault
-    mkValueStringDefault
-    toKeyValue
-    ;
 
   enumFromAttrs =
     enum_values:
diff --git a/nixos/modules/services/networking/scion/scion-ip-gateway.nix b/nixos/modules/services/networking/scion/scion-ip-gateway.nix
index 1801828c8ad0..2276e8189fb2 100644
--- a/nixos/modules/services/networking/scion/scion-ip-gateway.nix
+++ b/nixos/modules/services/networking/scion/scion-ip-gateway.nix
@@ -12,7 +12,7 @@ let
   cfg = config.services.scion.scion-ip-gateway;
   toml = pkgs.formats.toml { };
   json = pkgs.formats.json { };
-  connectionDir = if globalCfg.stateless then "/run" else "/var/lib";
+
   defaultConfig = {
     tunnel = { };
     gateway = {
diff --git a/nixos/modules/services/search/opensearch-dashboards.nix b/nixos/modules/services/search/opensearch-dashboards.nix
index b5d207399e71..580d41f06e99 100644
--- a/nixos/modules/services/search/opensearch-dashboards.nix
+++ b/nixos/modules/services/search/opensearch-dashboards.nix
@@ -8,7 +8,6 @@
 }:
 let
   inherit (lib)
-    mkEnableOption
     mkIf
     mkOption
     types
diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
index 7374cad4f260..300a12710f62 100644
--- a/nixos/modules/services/torrent/torrentstream.nix
+++ b/nixos/modules/services/torrent/torrentstream.nix
@@ -7,7 +7,7 @@
 
 let
   cfg = config.services.torrentstream;
-  dataDir = "/var/lib/torrentstream/";
+
 in
 {
   options.services.torrentstream = {
diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index bd7cc6f13a03..cd3142624089 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -16,7 +16,6 @@ let
     ;
 
   cfg = config.services.go2rtc;
-  opt = options.services.go2rtc;
 
   format = pkgs.formats.yaml { };
   configFile = format.generate "go2rtc.yaml" cfg.settings;
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f7dc06377c05..5743fd2de5cc 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -882,11 +882,7 @@ in
         ''
         + lib.optionalString (podConfigFlags != "") (
           let
-            flags = lib.concatStringsSep " " (
-              [ "--no-interaction" ]
-              ++ lib.optional cfg.debug "-vvv"
-              ++ lib.optional (!cfg.debug && cfg.verbose) "-v"
-            );
+
           in
           ''
             ${lib.getExe package} config ${podConfigFlags}
diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index f69b7e3fc1f7..08481c5ab5ec 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -15,7 +15,7 @@ let
     types
     ;
   format = pkgs.formats.yaml { };
-  python = pkgs.python3;
+
 in
 
 {
diff --git a/nixos/modules/services/web-servers/lighttpd/collectd.nix b/nixos/modules/services/web-servers/lighttpd/collectd.nix
index c34bb2c3706d..a84159fbb215 100644
--- a/nixos/modules/services/web-servers/lighttpd/collectd.nix
+++ b/nixos/modules/services/web-servers/lighttpd/collectd.nix
@@ -10,7 +10,6 @@ with lib;
 
 let
   cfg = config.services.lighttpd.collectd;
-  opt = options.services.lighttpd.collectd;
 
   collectionConf = pkgs.writeText "collection.conf" ''
     datadir: "${config.services.collectd.dataDir}"
diff --git a/nixos/tests/calibre-web.nix b/nixos/tests/calibre-web.nix
index 27080e5626ba..0ea3d98213b6 100644
--- a/nixos/tests/calibre-web.nix
+++ b/nixos/tests/calibre-web.nix
@@ -2,7 +2,7 @@
 
 let
   port = 3142;
-  defaultPort = 8083;
+
   libraryPath = "/var/lib/test-books";
 in
 {
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index cbedbc64fb8b..089f114efc22 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -14,7 +14,7 @@ let
       password = "password";
     }
   ];
-  jmxRolesFile = ./cassandra-jmx-roles;
+
   jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
   jmxPort = 7200; # Non-standard port so it doesn't accidentally work
   jmxPortStr = toString jmxPort;
diff --git a/nixos/tests/common/auto.nix b/nixos/tests/common/auto.nix
index 1be1851a7f4b..4a5bd999bf36 100644
--- a/nixos/tests/common/auto.nix
+++ b/nixos/tests/common/auto.nix
@@ -1,7 +1,7 @@
 { config, lib, ... }:
 
 let
-  dmcfg = config.services.xserver.displayManager;
+
   cfg = config.test-support.displayManager.auto;
 in
 {
diff --git a/nixos/tests/dublin-traceroute.nix b/nixos/tests/dublin-traceroute.nix
index 51532ede15eb..5ac4ed4b9f2a 100644
--- a/nixos/tests/dublin-traceroute.nix
+++ b/nixos/tests/dublin-traceroute.nix
@@ -5,17 +5,7 @@
 # for the client.
 { pkgs, lib, ... }:
 let
-  routerBase = lib.mkMerge [
-    {
-      virtualisation.vlans = [
-        2
-        1
-      ];
-      networking.nftables.enable = true;
-      networking.nat.internalIPs = [ "192.168.1.0/24" ];
-      networking.nat.externalInterface = "eth1";
-    }
-  ];
+
 in
 {
   name = "dublin-traceroute";
diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 9461d8b953a6..29d3757681fd 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -14,7 +14,7 @@
 let
   inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
   initialRootPassword = "notproduction";
-  rootProjectId = "2";
+
   rootPAT = "root-PAT-01234567890";
 
   aliceUsername = "alice";
@@ -25,7 +25,7 @@ let
   alicePAT = "alice-PAT-0123456789";
 
   bobUsername = "bob";
-  bobUserId = "3";
+
   bobPassword = "XwkkBbl2SiIwabQzgcoaTbhsotijEEtF";
   bobProjectId = "2";
   bobPAT = "bob-PAT-012345678901";
diff --git a/nixos/tests/google-oslogin/server.nix b/nixos/tests/google-oslogin/server.nix
index cd6305678178..bf79c190d980 100644
--- a/nixos/tests/google-oslogin/server.nix
+++ b/nixos/tests/google-oslogin/server.nix
@@ -1,7 +1,6 @@
 { pkgs, ... }:
 let
   inherit (import ./../ssh-keys.nix pkgs)
-    snakeOilPrivateKey
     snakeOilPublicKey
     ;
 in
diff --git a/nixos/tests/intune.nix b/nixos/tests/intune.nix
index 3a271353a22c..e343bff2f464 100644
--- a/nixos/tests/intune.nix
+++ b/nixos/tests/intune.nix
@@ -26,7 +26,7 @@
   nodes.pam =
     { nodes, ... }:
     let
-      user = nodes.machine.users.users.alice;
+
     in
     {
       services.intune.enable = true;
diff --git a/nixos/tests/libuiohook.nix b/nixos/tests/libuiohook.nix
index 47114bcd8e88..1c5df74385c7 100644
--- a/nixos/tests/libuiohook.nix
+++ b/nixos/tests/libuiohook.nix
@@ -24,7 +24,7 @@
   testScript =
     { nodes, ... }:
     let
-      user = nodes.client.users.users.alice;
+
     in
     ''
       client.wait_for_x()
diff --git a/nixos/tests/lomiri-camera-app.nix b/nixos/tests/lomiri-camera-app.nix
index 8eee6911814e..71cfb698e31d 100644
--- a/nixos/tests/lomiri-camera-app.nix
+++ b/nixos/tests/lomiri-camera-app.nix
@@ -61,8 +61,7 @@ in
 
       testScript =
         let
-          qrLabel = "Feed";
-          qrContent = "Test";
+
         in
         ''
           import datetime
diff --git a/nixos/tests/matrix/dendrite.nix b/nixos/tests/matrix/dendrite.nix
index a35675bfde3e..956e48fecb82 100644
--- a/nixos/tests/matrix/dendrite.nix
+++ b/nixos/tests/matrix/dendrite.nix
@@ -1,6 +1,5 @@
 { pkgs, ... }:
 let
-  homeserverUrl = "http://homeserver:8008";
 
   private_key = pkgs.runCommand "matrix_key.pem" {
     buildInputs = [ pkgs.dendrite ];
diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
index ca4d55a161ce..36e7a5caafee 100644
--- a/nixos/tests/matter-server.nix
+++ b/nixos/tests/matter-server.nix
@@ -1,7 +1,7 @@
 { pkgs, lib, ... }:
 
 let
-  chipVersion = pkgs.python3Packages.home-assistant-chip-core.version;
+
 in
 
 {
diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
index ea9dcf34e4d8..c05990ffb8dd 100644
--- a/nixos/tests/nats.nix
+++ b/nixos/tests/nats.nix
@@ -48,7 +48,7 @@ in
 
   testScript =
     let
-      file = "/tmp/msg";
+
     in
     ''
       def nats_cmd(*args):
diff --git a/nixos/tests/nebula/reload.nix b/nixos/tests/nebula/reload.nix
index 1495dbadc473..7ccbf2b2e9e2 100644
--- a/nixos/tests/nebula/reload.nix
+++ b/nixos/tests/nebula/reload.nix
@@ -3,7 +3,6 @@ let
 
   inherit (import ../ssh-keys.nix pkgs)
     snakeOilPrivateKey
-    snakeOilPublicKey
     ;
 
 in
diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
index 8e46ccd7f9d8..f255891ab8c3 100644
--- a/nixos/tests/nixops/default.nix
+++ b/nixos/tests/nixops/default.nix
@@ -107,7 +107,7 @@ let
         '';
     };
 
-  inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+  inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey;
 
 in
 tests
diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
index 13fc9ad6cd28..ca2e71d2b75a 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -13,7 +13,6 @@ let
       ./ssh-keys.nix;
 
   inherit (import ssh-keys pkgs)
-    snakeOilPrivateKey
     snakeOilPublicKey
     ;
 in
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index 1258e00c6079..808ebabec4de 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -1,7 +1,7 @@
 { lib, pkgs, ... }:
 let
   inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-  backupPath = "/home/backup";
+
 in
 {
   name = "pgbackrest-sftp";
diff --git a/nixos/tests/sftpgo.nix b/nixos/tests/sftpgo.nix
index d8c02a3bc9cc..7d6f6f123756 100644
--- a/nixos/tests/sftpgo.nix
+++ b/nixos/tests/sftpgo.nix
@@ -128,11 +128,11 @@ let
 
   adminUsername = "admin";
   adminPassword = "secretadminpassword";
-  aliceUsername = "alice";
+
   alicePassword = "secretalicepassword";
-  bobUsername = "bob";
+
   bobPassword = "secretbobpassword";
-  eveUsername = "eve";
+
   evePassword = "secretevepassword";
   sharedFolderName = "shared";
 
diff --git a/nixos/tests/signal-desktop.nix b/nixos/tests/signal-desktop.nix
index fb2263f38a88..6d9e56f4950a 100644
--- a/nixos/tests/signal-desktop.nix
+++ b/nixos/tests/signal-desktop.nix
@@ -42,7 +42,7 @@ in
   testScript =
     { nodes, ... }:
     let
-      user = nodes.machine.users.users.alice;
+
     in
     ''
       start_all()
diff --git a/nixos/tests/tinc/default.nix b/nixos/tests/tinc/default.nix
index bec266154fe4..0b2e2d32446d 100644
--- a/nixos/tests/tinc/default.nix
+++ b/nixos/tests/tinc/default.nix
@@ -3,8 +3,6 @@ import ../make-test-python.nix (
   let
     snakeoil-keys = import ./snakeoil-keys.nix;
 
-    hosts = lib.attrNames snakeoil-keys;
-
     subnetOf =
       name: config:
       let
diff --git a/pkgs/applications/editors/android-studio/linux.nix b/pkgs/applications/editors/android-studio/linux.nix
index 4ea463cfecdb..eab7ed74e8b1 100644
--- a/pkgs/applications/editors/android-studio/linux.nix
+++ b/pkgs/applications/editors/android-studio/linux.nix
@@ -82,7 +82,7 @@
 }:
 
 let
-  filename = "android-studio-${version}-linux.tar.gz";
+
   source = sources.${stdenv.hostPlatform.system};
 
   androidStudio = stdenv.mkDerivation {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
index 62ae7497df0c..dfad9d655247 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
@@ -28,11 +28,6 @@
 
 self:
 let
-
-  inherit (import ./lib-override-helper.nix pkgs lib)
-    markBroken
-    ;
-
   # Use custom elpa url fetcher with fallback/uncompress
   fetchurl = buildPackages.callPackage ./fetchelpa.nix { };
 
diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 16a5bbebef24..efce94831074 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -28,7 +28,7 @@
 
 let
   pname = "sublimetext3";
-  packageAttribute = "sublime3${lib.optionalString dev "-dev"}";
+
   binaries = [
     "sublime_text"
     "plugin_host"
@@ -41,8 +41,7 @@ let
     "sublime3"
   ];
   downloadUrl = "https://download.sublimetext.com/sublime_text_3_build_${buildVersion}_${arch}.tar.bz2";
-  versionUrl = "https://download.sublimetext.com/latest/${if dev then "dev" else "stable"}";
-  versionFile = toString ./packages.nix;
+
   archSha256 = if stdenv.hostPlatform.system == "i686-linux" then x32sha256 else x64sha256;
   arch = if stdenv.hostPlatform.system == "i686-linux" then "x32" else "x64";
 
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 9a22118e0eb8..fc1128b1a51e 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -12,7 +12,6 @@ let
   inherit (pkgs)
     stdenv
     fetchurl
-    fetchpatch
     pkg-config
     intltool
     glib
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e03bcdbc1cea..73a78c31caa9 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -122,18 +122,6 @@ let
   # source tree.
   extraAttrs = buildFun base;
 
-  githubPatch =
-    {
-      commit,
-      hash,
-      revert ? false,
-      excludes ? [ ],
-    }:
-    fetchpatch {
-      url = "https://github.com/chromium/chromium/commit/${commit}.patch";
-      inherit hash revert excludes;
-    };
-
   mkGnFlags =
     let
       # Serialize Nix types into GN types according to this document:
diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index c2d80c0af538..68c12f85d42f 100644
--- a/pkgs/applications/networking/cluster/helm/wrapper.nix
+++ b/pkgs/applications/networking/cluster/helm/wrapper.nix
@@ -15,9 +15,6 @@ let
     }:
     let
 
-      initialMakeWrapperArgs = [
-      ];
-
       pluginsDir = symlinkJoin {
         name = "helm-plugins";
         paths = plugins;
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..890985ad5f88 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -80,7 +80,6 @@ let
     optionalAttrs
     optionals
     optionalString
-    platforms
     removePrefix
     replaceStrings
     ;
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0dacd8b93c53..ee1ba77bc172 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -108,7 +108,7 @@ let
     versionAtLeast
     ;
 
-  inherit (stdenvNoCC) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenvNoCC) hostPlatform targetPlatform;
 
   includeFortifyHeaders' =
     if includeFortifyHeaders != null then
@@ -131,9 +131,6 @@ let
   cc_solib =
     optionalString (!nativeTools) (getLib cc)
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
-  cc_bin =
-    optionalString (!nativeTools) (getBin cc)
-    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index a37cdd004c04..05b20649f45e 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -783,7 +783,6 @@ rec {
 
   etc =
     let
-      inherit (pkgs) lib;
       nixosCore = (
         evalMinimalConfig (
           { config, ... }:
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index e7bc9e80cbfd..134128bed2f6 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -198,7 +198,6 @@ stdenvNoCC.mkDerivation (
     args' = transformArgs finalAttrs args;
     inherit (args')
       nugetDeps
-      runtimeId
       meta
       dotnet-sdk
       ;
diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index 9d3005b92078..083e76f59ff5 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -27,8 +27,6 @@ lib.fetchers.withNormalizedHash { } (
 
   let
     inherit (lib)
-      concatMapStringsSep
-      concatStringsSep
       fetchers
       optional
       ;
diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index ef14999254ff..6df8442a44b4 100644
--- a/pkgs/build-support/fetchtorrent/tests.nix
+++ b/pkgs/build-support/fetchtorrent/tests.nix
@@ -20,16 +20,6 @@ let
   #
   # For more information, see the discussion at
   # https://github.com/NixOS/nixpkgs/pull/432091/files/bd13421b2b70f3f125061018c800439ef2d43e8d#r2264073113
-  sintel.meta = {
-    description = "An open source short film to show off open source technologies.";
-    longDescription = ''
-      An independently produced short film, initiated by the Blender Foundation
-      as a means to further improve and validate the free/open source 3D
-      creation suite Blender.
-    '';
-    license = lib.licenses.cc-by-30;
-    homepage = "https://durian.blender.org/";
-  };
 
   # Via https://webtorrent.io/free-torrents
   http.url = "${./test-sintel.torrent}";
@@ -49,15 +39,6 @@ let
     sed 's/.*  //' ${./test-hashes.sha512sum} | xargs rm --verbose &&
     popd || exit 1
   '';
-  unflattened.postFetch = ''
-    pushd "$out" &&
-    pushd Sintel &&
-    sha512sum --check --strict ${./test-hashes.sha512sum} &&
-    sed 's/.*  //' ${./test-hashes.sha512sum} | xargs rm --verbose &&
-    popd &&
-    rm --dir --verbose Sintel &&
-    popd || exit 1
-  '';
 
   fetchtorrentWithHash =
     args:
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 19aa80517f38..8444044e2d45 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -20,7 +20,6 @@ let
     head
     isList
     isString
-    length
     mapAttrs'
     match
     nameValuePair
diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index 46d30b426857..db6518cbf5e4 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -23,14 +23,11 @@ let
     removePrefix
     replaceStrings
     stringToCharacters
-    sub
     toList
-    trace
     ;
 
   inherit (lib.strings) match split typeOf;
 
-  debug = a: trace a a;
   last = l: elemAt l ((length l) - 1);
 in
 rec {
diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e2f853d24e37..08db7c2d0d63 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -12,7 +12,6 @@ let
     match
     elemAt
     toJSON
-    toFile
     removeAttrs
     ;
   inherit (lib) importJSON mapAttrs;
diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index 7ae6b0207c73..3d108a2b28d7 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     let
       addFlags = optionalString stdenv.targetPlatform.isStatic "--static";
       shell = getBin stdenvNoCC.shell + stdenvNoCC.shell.shellPath or "";
-      prog = "${getBin pkg-config}/bin/${baseBinName}";
+
     in
     ''
       mkdir -p $out/bin $out/nix-support
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 6ad860d4fac9..b27d488b467d 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -13,7 +13,6 @@ let
     lcov
     libtool
     makeGCOVReport
-    runCommand
     stdenv
     vmTools
     xz
diff --git a/pkgs/build-support/rocq/extra-lib-common.nix b/pkgs/build-support/rocq/extra-lib-common.nix
index db361d265880..6b4dc7057ed8 100644
--- a/pkgs/build-support/rocq/extra-lib-common.nix
+++ b/pkgs/build-support/rocq/extra-lib-common.nix
@@ -10,7 +10,6 @@ let
     head
     isFunction
     length
-    recursiveUpdate
     splitVersion
     tail
     take
diff --git a/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix b/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
index 1155338c2fb1..dff1cfb92d95 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
@@ -5,20 +5,7 @@
   fetchgit,
 }:
 let
-  kernel = stdenv.buildPlatform.parsed.kernel.name;
-  abi = stdenv.buildPlatform.parsed.abi.name;
-  include =
-    includedFiles: src:
-    builtins.filterSource (
-      path: type:
-      lib.lists.any (
-        f:
-        let
-          p = toString (src + ("/" + f));
-        in
-        (path == p) || (type == "directory" && lib.strings.hasPrefix path p)
-      ) includedFiles
-    ) src;
+
   updateFeatures =
     f: up: functions:
     builtins.deepSeq f (
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..adc318b7ea86 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -11,13 +11,10 @@
 
 let
   inherit (lib)
-    optionalAttrs
     optionalString
     hasPrefix
-    warn
     map
     isList
-    foldl'
     ;
   hasRootPrefix = hasPrefix "/";
 in
diff --git a/pkgs/build-support/writers/data.nix b/pkgs/build-support/writers/data.nix
index 66d201f5a6b2..327c36386d96 100644
--- a/pkgs/build-support/writers/data.nix
+++ b/pkgs/build-support/writers/data.nix
@@ -4,13 +4,6 @@
   formats,
   runCommand,
 }:
-let
-  inherit (lib)
-    last
-    optionalString
-    types
-    ;
-in
 {
   makeDataWriter = throw "pkgs.writers.makeDataWriter has been removed. Use pkgs.writeTextFile instead.";
 
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index 91dd57a23763..0983e4d29ae1 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -19,7 +19,6 @@ let
   inherit (lib) getExe recurseIntoAttrs;
 
   inherit (writers)
-    makeFSharpWriter
     writeBash
     writeBashBin
     writeBabashka
diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
index 5715b1fa062d..17752d5de7b0 100644
--- a/pkgs/by-name/ap/apkeditor/package.nix
+++ b/pkgs/by-name/ap/apkeditor/package.nix
@@ -14,7 +14,7 @@ let
   REAndroidLibrary =
     args:
     let
-      inherit (args) pname version projectName;
+      inherit (args) projectName;
       outJar = "share/${projectName}/${projectName}.jar";
       self = stdenv.mkDerivation (
         {
diff --git a/pkgs/by-name/as/astc-encoder/package.nix b/pkgs/by-name/as/astc-encoder/package.nix
index dd3ec45281ba..aca1e480a04e 100644
--- a/pkgs/by-name/as/astc-encoder/package.nix
+++ b/pkgs/by-name/as/astc-encoder/package.nix
@@ -9,9 +9,6 @@
 let
   inherit (lib)
     head
-    licenses
-    maintainers
-    platforms
     replaceStrings
     toList
     ;
diff --git a/pkgs/by-name/br/breseq/tests/breseq.nix b/pkgs/by-name/br/breseq/tests/breseq.nix
index 0b0975206373..b190289d22c5 100644
--- a/pkgs/by-name/br/breseq/tests/breseq.nix
+++ b/pkgs/by-name/br/breseq/tests/breseq.nix
@@ -3,10 +3,6 @@
   breseq,
 }:
 
-let
-  inherit (breseq) pname version;
-in
-
 runCommand "breseq-tests" { meta.timeout = 60; } ''
   echo "Testing breseq - breseq executable"
   export TESTBINPREFIX=${breseq}/bin
diff --git a/pkgs/by-name/br/breseq/tests/gdtools.nix b/pkgs/by-name/br/breseq/tests/gdtools.nix
index fbb78e221d97..2dda4ff5f457 100644
--- a/pkgs/by-name/br/breseq/tests/gdtools.nix
+++ b/pkgs/by-name/br/breseq/tests/gdtools.nix
@@ -3,10 +3,6 @@
   breseq,
 }:
 
-let
-  inherit (breseq) pname version;
-in
-
 runCommand "breseq-tests" { meta.timeout = 60; } ''
   echo "Testing breseq - gdtools executable"
   export TESTBINPREFIX=${breseq}/bin
diff --git a/pkgs/by-name/ce/celestegame/celeste.nix b/pkgs/by-name/ce/celestegame/celeste.nix
index 3b34646f3f64..cd33cfb9b871 100644
--- a/pkgs/by-name/ce/celestegame/celeste.nix
+++ b/pkgs/by-name/ce/celestegame/celeste.nix
@@ -30,7 +30,7 @@
 # The ARM support doesn't seem promising because the builder needs to fetch fmod libraries somehow, which requires an account.
 # Though this whole process of registration and downloading can possibly be automated, this is probably against the TOS.
 let
-  pname = "celeste-unwrapped";
+
   version = "1.4.0.0";
   downloadPage = "https://maddymakesgamesinc.itch.io/celeste";
   description = "2D platformer game about climing a mountain";
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 6a45ec6fac3c..6f2fb2b51327 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "celeste";
-  phome = "$out/${celesteHomeRelative}";
+
   executableName = "Celeste";
 
   writableDir' =
diff --git a/pkgs/by-name/ch/chez-racket/package.nix b/pkgs/by-name/ch/chez-racket/package.nix
index 240b72ba14a5..bc50ce3758ea 100644
--- a/pkgs/by-name/ch/chez-racket/package.nix
+++ b/pkgs/by-name/ch/chez-racket/package.nix
@@ -31,7 +31,6 @@ let
     else
       throw "Add ${stdenv.hostPlatform.uname.system} to chezOs to enable building chez-racket";
 
-  inherit (stdenv.hostPlatform) system;
   chezSystem = "t${chezArch}${chezOs}";
   # Chez Scheme uses an ad-hoc `configure`, hence we don't use the usual
   # stdenv abstractions.
diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index c283b7ca8057..246891215c52 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -45,9 +45,7 @@ let
   inherit (metadata)
     meta
     binaryName
-    desktopName
     self
-    branch
     ;
 
   pkgArgs = removeAttrs (args // metadata // { inherit source; }) [
diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index 810d5d23481c..2470c0c4fe54 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -58,7 +58,6 @@ let
     });
   inherit (lib)
     filterAttrs
-    isDerivation
     mapAttrs'
     nameValuePair
     removeSuffix
diff --git a/pkgs/by-name/hc/hci/package.nix b/pkgs/by-name/hc/hci/package.nix
index b8fdfb2c3032..da0aa63d01b7 100644
--- a/pkgs/by-name/hc/hci/package.nix
+++ b/pkgs/by-name/hc/hci/package.nix
@@ -11,8 +11,6 @@ let
   inherit (haskell.lib.compose)
     overrideCabal
     addBuildTools
-    justStaticExecutables
-    appendConfigureFlags
     ;
   inherit (lib) makeBinPath;
   bundledBins = lib.optional stdenv.hostPlatform.isLinux crun;
diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index a19b79407828..4d4ac28f5b25 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -25,7 +25,7 @@
 }:
 
 let
-  inherit (lib) optional optionals;
+  inherit (lib) optional;
 in
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 55c276844511..2d5416b9d3fa 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -69,13 +69,6 @@ let
     hplipPlatforms.${stdenv.hostPlatform.system}
       or (throw "HPLIP not supported on ${stdenv.hostPlatform.system}");
 
-  pluginArches = [
-    "x86_32"
-    "x86_64"
-    "arm32"
-    "arm64"
-  ];
-
   makeWrapperArgs = [
     "--prefix"
     "PATH"
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 19b2c9601a7b..ab12fc788361 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -128,11 +128,6 @@ let
 
   libSrc = name: if srcOverridep name then srcs.${name} else libSrcFetch name;
   # TODO does it make sense to only have one version for all libs?
-  libVersion =
-    if srcOverridep "libVersion" then
-      srcs.libVersion
-    else
-      versionsImport.${baseName}.libVersion.version;
 
   wxGTK = wxwidgets_3_3;
   python = python3;
diff --git a/pkgs/by-name/kn/knockoutcitylauncher/package.nix b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
index c327634e2819..a6d68a06cf34 100644
--- a/pkgs/by-name/kn/knockoutcitylauncher/package.nix
+++ b/pkgs/by-name/kn/knockoutcitylauncher/package.nix
@@ -10,7 +10,7 @@
 }:
 let
   electron = electron_43;
-  stdenv = stdenvNoCC;
+
 in
 buildNpmPackage (finalAttrs: {
   pname = "knockoutcitylauncher";
diff --git a/pkgs/by-name/lu/lugaru/package.nix b/pkgs/by-name/lu/lugaru/package.nix
index d8521a9b203c..d07487ae08d7 100644
--- a/pkgs/by-name/lu/lugaru/package.nix
+++ b/pkgs/by-name/lu/lugaru/package.nix
@@ -17,7 +17,6 @@
 let
   inherit (lib)
     licenses
-    maintainers
     platforms
     ;
 in
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index aa60342d79d0..f98688d677e5 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -33,7 +33,7 @@ let
     trivial
     ;
 
-  inherit (cudaPackages) cudaAtLeast flags cudaOlder;
+  inherit (cudaPackages) flags;
 
   supportedGpuTargets = [
     "700"
diff --git a/pkgs/by-name/me/mesa_glu/package.nix b/pkgs/by-name/me/mesa_glu/package.nix
index 792c7733acd9..07ee4d83e033 100644
--- a/pkgs/by-name/me/mesa_glu/package.nix
+++ b/pkgs/by-name/me/mesa_glu/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     let
-      inherit (finalAttrs) pname version;
+      inherit (finalAttrs) version;
     in
     fetchurl {
       url = "https://mesa.freedesktop.org/archive/glu/glu-${version}.tar.xz";
diff --git a/pkgs/by-name/mk/mkl/package.nix b/pkgs/by-name/mk/mkl/package.nix
index 0b8dd5091d61..d848ad69ba22 100644
--- a/pkgs/by-name/mk/mkl/package.nix
+++ b/pkgs/by-name/mk/mkl/package.nix
@@ -29,7 +29,7 @@ let
   rel = if stdenvNoCC.hostPlatform.isDarwin then "43558" else "46342";
 
   # Intel openmp uses its own versioning.
-  openmpVersion = "2023.1.0";
+
   openmpRel = "46305";
 
   # Thread Building Blocks release.
diff --git a/pkgs/by-name/mo/mobilizon/mix.nix b/pkgs/by-name/mo/mobilizon/mix.nix
index 7c6f9cd65777..1af4ec79a1ff 100644
--- a/pkgs/by-name/mo/mobilizon/mix.nix
+++ b/pkgs/by-name/mo/mobilizon/mix.nix
@@ -7,7 +7,6 @@
 let
   buildRebar3 = lib.makeOverridable beamPackages.buildRebar3;
   buildMix = lib.makeOverridable beamPackages.buildMix;
-  buildErlangMk = lib.makeOverridable beamPackages.buildErlangMk;
 
   self = packages // (overrides self packages);
 
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..e06bf6b91968 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -35,7 +35,7 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
+
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
   inherit (cudaPackages) cuda_nvcc;
 
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index bb7d64191118..80ee6ccfdb4e 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -32,7 +32,6 @@ let
     qttools
     qtmultimedia
     qtwebengine
-    qmake
     wrapQtAppsHook
     quazip
     ;
diff --git a/pkgs/by-name/or/orbstack/package.nix b/pkgs/by-name/or/orbstack/package.nix
index fd3149cd54b0..b2ee7e3ec7d7 100644
--- a/pkgs/by-name/or/orbstack/package.nix
+++ b/pkgs/by-name/or/orbstack/package.nix
@@ -6,7 +6,6 @@
   installShellFiles,
 }:
 let
-  inherit (stdenvNoCC.hostPlatform) system;
   version = "2.2.4-21120";
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/os/osmo-hnbgw/package.nix b/pkgs/by-name/os/osmo-hnbgw/package.nix
index 34f9edd90a90..2fedf4b9b48e 100644
--- a/pkgs/by-name/os/osmo-hnbgw/package.nix
+++ b/pkgs/by-name/os/osmo-hnbgw/package.nix
@@ -13,10 +13,6 @@
   osmo-mgw,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-hnbgw";
   version = "1.4.0";
diff --git a/pkgs/by-name/os/osmo-hnodeb/package.nix b/pkgs/by-name/os/osmo-hnodeb/package.nix
index f9af72fe3188..a5af7ed74694 100644
--- a/pkgs/by-name/os/osmo-hnodeb/package.nix
+++ b/pkgs/by-name/os/osmo-hnodeb/package.nix
@@ -13,10 +13,6 @@
   osmo-iuh,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-hnodeb";
   version = "0.1.1";
diff --git a/pkgs/by-name/os/osmo-iuh/package.nix b/pkgs/by-name/os/osmo-iuh/package.nix
index 367d294feb09..41242cd50797 100644
--- a/pkgs/by-name/os/osmo-iuh/package.nix
+++ b/pkgs/by-name/os/osmo-iuh/package.nix
@@ -12,10 +12,6 @@
   python3,
 }:
 
-let
-  inherit (stdenv.hostPlatform) isLinux;
-in
-
 stdenv.mkDerivation rec {
   pname = "osmo-iuh";
   version = "1.6.0";
diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index aa0e71380764..c61da60f7804 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -36,12 +36,9 @@
 }:
 
 let
-  cpuName = stdenv.hostPlatform.parsed.cpu.name;
 
   version = lib.getVersion edk2;
 
-  OvmfPkKek1AppPrefix = "4e32566d-8e9e-4f52-81d3-5bb9715f9727";
-
   debian-edk-src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "qemu-team";
@@ -57,8 +54,6 @@ let
     hash = "sha256-n/6T5UBwW8U49mYhITRZRgy2tNdipeU4ZgGGDu9OTkg=";
   };
 
-  buildPrefix = "Build/*/*";
-
 in
 
 edk2.mkDerivation projectDscPath (finalAttrs: {
diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
index 3fa737b75554..6fce0c0d7f3e 100644
--- a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
+++ b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
@@ -47,9 +47,7 @@ lib.extendMkDerivation {
     # 2. Configuration Source: When declaring the plugin in a Packer template, the `source`
     #    attribute must match this GitHub address format (e.g.: "github.com/$OWNER/$TYPE")
     let
-      _ = lib.assertMsg (
-        src ? repo && src ? owner && src ? githubBase
-      ) "mk-packer-plugin: fetchFromGitHub is currently the only supported fetcher";
+
       suffix =
         platformSuffix."${stdenv.hostPlatform.system}"
           or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index e5987525a26f..4e262aeaa070 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  system = stdenv.hostPlatform.system;
+
   registry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 9501e73b7d21..2b24e8e79fb8 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -28,8 +28,6 @@
   nix-update-script,
 }:
 let
-  inherit (dotnetCorePackages) fetchNupkg;
-
   buildInfo = {
     id = "NixOS";
     name = "for NixOS";
diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
index 9dd16d489a0c..dc04b83d074f 100644
--- a/pkgs/by-name/pu/purescm/package.nix
+++ b/pkgs/by-name/pu/purescm/package.nix
@@ -6,8 +6,6 @@
 }:
 
 let
-  inherit (lib) fileset;
-
   packageLock = builtins.fromJSON (builtins.readFile ./manifests/package-lock.json);
 
   pname = "purescm";
diff --git a/pkgs/by-name/pw/pwgen-secure/package.nix b/pkgs/by-name/pw/pwgen-secure/package.nix
index 89a8e73473e2..75c7358c2429 100644
--- a/pkgs/by-name/pw/pwgen-secure/package.nix
+++ b/pkgs/by-name/pw/pwgen-secure/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  inherit (python3Packages) buildPythonApplication pythonOlder;
+  inherit (python3Packages) buildPythonApplication;
 
 in
 buildPythonApplication rec {
diff --git a/pkgs/by-name/ra/ratchet/tests.nix b/pkgs/by-name/ra/ratchet/tests.nix
index aefa1fedee05..d3c4e8be7273 100644
--- a/pkgs/by-name/ra/ratchet/tests.nix
+++ b/pkgs/by-name/ra/ratchet/tests.nix
@@ -3,7 +3,7 @@
   ratchet,
 }:
 let
-  inherit (ratchet) pname version;
+  inherit (ratchet) pname;
 in
 runCommand "${pname}-tests" { meta.timeout = 60; } ''
   set -euo pipefail
diff --git a/pkgs/by-name/sk/sketchybar/package.nix b/pkgs/by-name/sk/sketchybar/package.nix
index 99dcd3520519..61ec95b3a27f 100644
--- a/pkgs/by-name/sk/sketchybar/package.nix
+++ b/pkgs/by-name/sk/sketchybar/package.nix
@@ -7,9 +7,6 @@
   versionCheckHook,
 }:
 
-let
-  inherit (stdenv.hostPlatform) system;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sketchybar";
   version = "2.24.1";
diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index 0f5d51a30194..e34f53a48cca 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -16,14 +16,7 @@
 let
   version = "0.10.1";
   # list of all theoretically available targets
-  targets = [
-    "genode"
-    "hvt"
-    "muen"
-    "spt"
-    "virtio"
-    "xen"
-  ];
+
 in
 stdenv.mkDerivation {
   pname = "solo5";
diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index e1aa038cf786..351c3ca35178 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -17,7 +17,7 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
+
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/te/teller/package.nix b/pkgs/by-name/te/teller/package.nix
index 1b403d0f0535..4033e261878a 100644
--- a/pkgs/by-name/te/teller/package.nix
+++ b/pkgs/by-name/te/teller/package.nix
@@ -10,7 +10,7 @@
 let
   pname = "teller";
   version = "2.0.7";
-  date = "2024-05-19";
+
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index 23937dba5dc8..963e1a50ddba 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -29,7 +29,6 @@ let
     nccl
     ;
 
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
index b783caa19ccf..13ed3320e32e 100644
--- a/pkgs/by-name/ve/vesta-viewer/package.nix
+++ b/pkgs/by-name/ve/vesta-viewer/package.nix
@@ -107,24 +107,6 @@ let
     ];
   };
 
-  darwinArgs = {
-    nativeBuildInputs = [
-      _7zz
-    ];
-    src = fetchurl {
-      url = "https://jp-minerals.org/vesta/archives/${version}/VESTA.dmg";
-      hash = "sha256-L8vj3MNwHo3m5wP1lByNjHZ4VTVOWSm0Aiw1ItosbSw=";
-    };
-    sourceRoot = "VESTA/VESTA";
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/Applications
-      cp -r *.app $out/Applications
-
-      runHook postInstall
-    '';
-  };
 in
 stdenvNoCC.mkDerivation (
   {
diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 6eded228a5d7..3517bd970443 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -11,7 +11,7 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index b4c8279f2c7e..19889a9bb026 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -20,7 +20,7 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
+
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 in
 
diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index b57110f091a9..185044db74ab 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -35,7 +35,6 @@ let
   inherit (lib)
     attrNames
     concatLists
-    recursiveUpdate
     zipAttrsWithNames
     ;
 
diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
index e4b042e24c82..61122ba9af7d 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -28,7 +28,6 @@
 }@attrs:
 
 let
-  debugInfoFlag = lib.optionalString (enableDebugInfo || erlang.debugInfo) "+debug_info";
 
   shell =
     drv:
diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index fdf3effd4bd8..14e7c40f942c 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -63,8 +63,6 @@ let
     "--verbose"
   ];
 
-  buildDirectly = shardsFile == null || crystalBinaries != { };
-
   mkCrystalBuildArgs =
     bin: attrs:
     lib.concatStringsSep " " (
diff --git a/pkgs/development/compilers/dotnet/source/combine-deps.nix b/pkgs/development/compilers/dotnet/source/combine-deps.nix
index 8e8886a953d9..46b5f64806ed 100644
--- a/pkgs/development/compilers/dotnet/source/combine-deps.nix
+++ b/pkgs/development/compilers/dotnet/source/combine-deps.nix
@@ -9,14 +9,11 @@ let
 
   inherit (pkgs.lib)
     concatMap
-    concatMapStringsSep
-    generators
     importJSON
     optionals
     replaceStrings
     sortOn
     strings
-    unique
     ;
 
   packages = concatMap (file: importJSON file) list;
diff --git a/pkgs/development/compilers/dotnet/source/default.nix b/pkgs/development/compilers/dotnet/source/default.nix
index 2f721ba39ca9..ec872a8dcef2 100644
--- a/pkgs/development/compilers/dotnet/source/default.nix
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -147,9 +147,9 @@ let
             old.passthru
             // (
               let
-                hostRid = systemToDotnetRid base.stdenv.hostPlatform.system;
+
                 hasILCompiler = base.hasILCompiler || withBaseRuntimes.hasILCompiler;
-                packageName = "runtime.${hostRid}.Microsoft.DotNet.ILCompiler";
+
                 mergePackages =
                   a: b:
                   let
diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
index cee2933fc6cf..b41076dac76d 100644
--- a/pkgs/development/compilers/dotnet/source/stage0.nix
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -99,7 +99,7 @@ let
           old.passthru or { }
           // (
             let
-              inherit (vmr) hostRid updateScript;
+              inherit (vmr) hostRid;
               otherRids = lib.remove hostRid (
                 map (system: dotnetCorePackages.systemToDotnetRid system) vmr.meta.platforms
               );
diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
index 2901db022070..b54c62570c65 100644
--- a/pkgs/development/compilers/gcc/all.nix
+++ b/pkgs/development/compilers/gcc/all.nix
@@ -20,7 +20,7 @@ let
     majorMinorVersion:
     let
       majorVersion = lib.versions.major majorMinorVersion;
-      atLeast = lib.versionAtLeast majorMinorVersion;
+
       attrName = "gcc${lib.replaceStrings [ "." ] [ "" ] majorMinorVersion}";
       pkg = lib.lowPrio (
         wrapCC (
diff --git a/pkgs/development/compilers/gcc/common/meta.nix b/pkgs/development/compilers/gcc/common/meta.nix
index ba96e80a633f..a564803be7ff 100644
--- a/pkgs/development/compilers/gcc/common/meta.nix
+++ b/pkgs/development/compilers/gcc/common/meta.nix
@@ -7,10 +7,8 @@
 let
   inherit (lib)
     licenses
-    maintainers
     platforms
     teams
-    versionOlder
     ;
 in
 {
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 6b7284111006..ea0f7bdbd6f8 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -29,7 +29,7 @@
 }:
 
 let
-  atLeast15 = lib.versionAtLeast version "15";
+
   atLeast14 = lib.versionAtLeast version "14";
   is16 = majorVersion == "16";
   is15 = majorVersion == "15";
diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
index 9642910ea15d..a12612e1bbbf 100644
--- a/pkgs/development/compilers/gerbil/gerbil-support.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-support.nix
@@ -184,7 +184,6 @@ in
         git-version
         meta
         softwareName
-        gerbil-package
         version-path
         gerbil
         gambit-params
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 56d0dfda9c8c..f8a6d3f3534b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -402,7 +402,7 @@ assert lib.assertMsg (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
   "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
 
 let
-  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenv) hostPlatform targetPlatform;
 
   # TODO(@Ericson2314) Make unconditional
   targetPrefix = lib.optionalString (
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 5f5fdaa44fa6..05d095c4dda0 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -58,7 +58,7 @@ let
   # use clean up the `cmakeFlags` rats nest below.
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
-  inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
+  inherit (stdenv.hostPlatform) isMusl isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
   havePython3 =
     # Python is not available for the following reasons:
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index ccb158f74fea..dd5dbcdaf449 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -58,7 +58,6 @@ let
     optional
     optionals
     optionalString
-    strings
     concatStrings
     ;
   pname = concatStrings [
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/support.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/support.nix
index 07525e1b656a..437bfc41f04c 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/support.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm2nix/support.nix
@@ -10,13 +10,12 @@ let
   inherit (lib)
     concatStrings
     listToAttrs
-    makeOverridable
     mapAttrsToList
     nameValuePair
     ;
   json = formats.json { };
 in
-rec {
+{
 
   # Derive a pin file from workspace state.
   mkPinFile =
@@ -37,7 +36,7 @@ rec {
     let
       inherit (import generated) workspaceStateFile hashes;
       workspaceState = lib.importJSON workspaceStateFile;
-      pinFile = mkPinFile workspaceState;
+
     in
     rec {
 
diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
index 561b9daa08b8..549eaf553ebf 100644
--- a/pkgs/development/cuda-modules/packages/gdrcopy.nix
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -12,7 +12,6 @@
   gitUpdater,
 }:
 let
-  inherit (_cuda.lib) _mkMetaBadPlatforms;
   inherit (lib) licenses maintainers teams;
 in
 backendStdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 794b80889a33..7fb35b667683 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -15,7 +15,7 @@ self: super:
 
 let
   inherit (pkgs) fetchpatch lib;
-  inherit (lib) throwIfNot versionOlder;
+  inherit (lib) versionOlder;
 
   warnAfterVersion =
     ver: pkg:
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index a335355ea620..5f473749be92 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -3,7 +3,7 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib darwin;
+  inherit (pkgs) lib;
 in
 
 with haskellLib;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index adf516e84147..12e7644f5de3 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -7,12 +7,6 @@ with haskellLib;
 let
   inherit (pkgs) lib;
 
-  warnAfterVersion =
-    ver: pkg:
-    lib.warnIf (lib.versionOlder ver
-      super.${pkg.pname}.version
-    ) "override for haskell.packages.ghc910.${pkg.pname} may no longer be needed" pkg;
-
 in
 
 {
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
index 625165fd46a0..f9641cb254c8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
@@ -1,10 +1,5 @@
 { pkgs, haskellLib }:
 
-let
-  inherit (pkgs) lib;
-
-in
-
 self: super: {
   # Disable GHC core libraries
   array = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 36bbe2539b5d..e573e8babc20 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -1,7 +1,7 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) fetchpatch lib;
+  inherit (pkgs) lib;
 in
 
 with haskellLib;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 9150d4031bc7..40bd85bda17a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -5,15 +5,8 @@ self: super:
 with haskellLib;
 
 let
-  inherit (pkgs.stdenv.hostPlatform) isDarwin;
   inherit (pkgs) lib;
 
-  warnAfterVersion =
-    ver: pkg:
-    lib.warnIf (lib.versionOlder ver
-      super.${pkg.pname}.version
-    ) "override for haskell.packages.ghc98.${pkg.pname} may no longer be needed" pkg;
-
 in
 
 {
diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 3d2268de643f..17edae5e5afd 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -1,9 +1,5 @@
 { pkgs, haskellLib }:
 
-let
-  inherit (pkgs) lib;
-in
-
 with haskellLib;
 
 # cabal2nix doesn't properly add dependencies conditional on arch(javascript)
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0170af29fd30..27bdf58c3684 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -278,7 +278,6 @@ let
     optional
     optionals
     optionalString
-    versionAtLeast
     concatStringsSep
     enableFeature
     optionalAttrs
diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
index 5ffba739be47..18486f96ffed 100644
--- a/pkgs/development/interpreters/dhall/build-dhall-url.nix
+++ b/pkgs/development/interpreters/dhall/build-dhall-url.nix
@@ -75,12 +75,8 @@ let
 
   cache = ".cache";
 
-  data = ".local/share";
-
   cacheDhall = "${cache}/dhall";
 
-  dataDhall = "${data}/dhall";
-
   sourceFile = "source.dhall";
 
 in
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 87b7b31f657c..cfcfc62deb1c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -37,7 +37,6 @@ let
   inherit (lib)
     concatMapStrings
     elem
-    extendDerivation
     fixedWidthString
     flip
     getName
@@ -45,7 +44,6 @@ let
     isBool
     max
     optional
-    optionalAttrs
     optionals
     optionalString
     removePrefix
diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index b28377f6dac1..e714a06d0f56 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -169,62 +169,6 @@ let
     buildDict buildArgs;
 
   # Function to compile txt dict files into Aspell dictionaries.
-  buildTxtDict =
-    {
-      langInputs ? [ ],
-      ...
-    }@args:
-    buildDict (
-      {
-        propagatedUserEnvPackages = langInputs;
-
-        preBuild = ''
-          # Aspell can't handle multiple data-dirs
-          # Copy everything we might possibly need
-          ${lib.concatMapStringsSep "\n" (p: ''
-            cp -a ${p}/lib/aspell/* .
-          '') ([ aspell ] ++ langInputs)}
-          export ASPELL_CONF="data-dir $(pwd)"
-
-          aspell-create() {
-            target=$1
-            shift
-            echo building $target
-            aspell create "$@" master ./$target.rws
-          }
-
-          words-only() {
-            awk -F'\t' '{print $1}' | sort | uniq
-          }
-
-          # drop comments
-          aspell-affix() {
-            words-only \
-              | grep -a -v '#' \
-              | aspell-create "$@"
-          }
-
-          # Hack: drop comments and words with affixes
-          aspell-plain() {
-            words-only \
-              | grep -a -v '#' \
-              | grep -a -v '/' \
-              | aspell-create "$@"
-          }
-
-          aspell-install() {
-            install -d $out/lib/aspell
-            for a in "$@"; do
-              echo installing $a
-              install -t $out/lib/aspell $a.rws
-            done
-          }
-        '';
-
-        dontUnpack = true;
-      }
-      // args
-    );
 
 in
 {
diff --git a/pkgs/development/libraries/gtksourceview/4.x.nix b/pkgs/development/libraries/gtksourceview/4.x.nix
index b5d07187da8d..10a48deebb79 100644
--- a/pkgs/development/libraries/gtksourceview/4.x.nix
+++ b/pkgs/development/libraries/gtksourceview/4.x.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     let
-      inherit (finalAttrs) pname version;
+      inherit (finalAttrs) version;
     in
     fetchurl {
       url = "mirror://gnome/sources/gtksourceview/${lib.versions.majorMinor version}/gtksourceview-${version}.tar.xz";
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 10af6fa5af42..bb9e64c60f70 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -109,7 +109,7 @@ let
 
   # It's necessary to consistently use backendStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
-  stdenv = throw "Use effectiveStdenv instead";
+
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 9e26c871a6ac..fcdb7adcaee9 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -20,41 +20,14 @@
 let
 
   inherit (lib)
-    length
-    filter
-    foldl
-    unique
-    id
-    concat
-    concatMap
-    mutuallyExclusive
-    findFirst
-    remove
-    setAttr
-    getAttr
-    hasAttr
-    attrNames
-    attrValues
-    filterAttrs
-    mapAttrs
-    splitString
-    concatStringsSep
     concatMapStringsSep
     replaceStrings
-    removeSuffix
-    hasInfix
     optionalString
     makeBinPath
-    makeLibraryPath
-    makeSearchPath
-    recurseIntoAttrs
     ;
 
   inherit (builtins)
     head
-    tail
-    elem
-    split
     storeDir
     ;
 
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index ec911d0913ed..3ae686e64287 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -10,17 +10,8 @@
 let
 
   inherit (pkgs.lib)
-    head
-    makeLibraryPath
-    makeSearchPath
-    setAttr
-    hasAttr
-    optionals
     optionalAttrs
     isDerivation
-    hasSuffix
-    splitString
-    remove
     ;
 
   # Used by builds that would otherwise attempt to write into storeDir.
diff --git a/pkgs/development/lua-modules/lib.nix b/pkgs/development/lua-modules/lib.nix
index 7b6598f6ee21..1f77b4fd2081 100644
--- a/pkgs/development/lua-modules/lib.nix
+++ b/pkgs/development/lua-modules/lib.nix
@@ -4,7 +4,6 @@
   lua,
 }:
 let
-  inherit (lib.generators) toLua;
   requiredLuaModules =
     drvs:
     let
diff --git a/pkgs/development/misc/resholve/cpython-2.7/default.nix b/pkgs/development/misc/resholve/cpython-2.7/default.nix
index e68c988ca0b4..130a0483773e 100644
--- a/pkgs/development/misc/resholve/cpython-2.7/default.nix
+++ b/pkgs/development/misc/resholve/cpython-2.7/default.nix
@@ -261,7 +261,6 @@ let
     ++ lib.optional stdenv.hostPlatform.isLinux "ac_cv_func_lchmod=no"
     ++ lib.optional static "LDFLAGS=-static";
 
-  strictDeps = true;
   buildInputs =
     lib.optional (stdenv ? cc && stdenv.cc.libc != null) stdenv.cc.libc
     ++ [
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 036a7df3655e..d29ea584f2f8 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -111,12 +111,7 @@ let
 
   androidSdk = androidComposition.androidsdk;
   platformTools = androidComposition.platform-tools;
-  firstSdkVersion = lib.foldl' (
-    s: x: if lib.strings.compareVersions (toString x) s < 0 then toString x else s
-  ) "100" androidComposition.platformVersions;
-  latestSdkVersion = lib.foldl' (
-    s: x: if lib.strings.compareVersions (toString x) s > 0 then toString x else s
-  ) "0" androidComposition.platformVersions;
+
   jdk = pkgs.jdk;
 in
 pkgs.mkShell rec {
diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
index 77a29a1f659d..3a55cce09241 100644
--- a/pkgs/development/python-modules/argostranslate/default.nix
+++ b/pkgs/development/python-modules/argostranslate/default.nix
@@ -29,7 +29,7 @@ let
     };
   };
 
-  inherit (stdenv.hostPlatform) isDarwin isLinux isAarch64;
+  inherit (stdenv.hostPlatform) isLinux isAarch64;
   isAarch64Linux = isLinux && isAarch64;
 in
 buildPythonPackage (finalAttrs: {
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 25313e7a1af3..1608b21a5a7c 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -61,7 +61,7 @@ let
 
   # It's necessary to consistently use backendStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
-  stdenv = throw "Use effectiveStdenv instead";
+
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
 
   meta = {
diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
index 0021639a0062..97e7a0b85f2e 100644
--- a/pkgs/development/python-modules/pixelmatch/default.nix
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -8,8 +8,7 @@
   pytest-benchmark,
 }:
 let
-  owner = "whtsky";
-  repo = "pixelmatch-py";
+
 in
 buildPythonPackage rec {
   pname = "pixelmatch";
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 950e7861b283..def1b7fa8960 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -41,8 +41,7 @@
 let
 
   # Hide symbols to prevent accidental use
-  rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
-  jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
+
 in
 
 buildPythonPackage (finalAttrs: {
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..040abaff8aa8 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -123,8 +123,6 @@ let
     ;
   inherit (cudaPackages) cudnn flags nccl;
 
-  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
-
   setBool = v: if v then "1" else "0";
 
   # Compiler and build tool used at runtime by torch.compile and torch.utils.cpp_extension
diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 034ffcd1e811..3418d46a9b4e 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -39,7 +39,6 @@ assert libmathdxSupport -> cudaSupport;
 
 let
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
-  stdenv = throw "Use effectiveStdenv instead of stdenv directly, as it may be replaced by cudaPackages.backendStdenv";
 
   libmathdx = callPackage ./libmathdx.nix { };
 in
diff --git a/pkgs/development/rocq-modules/TypedExtraction/default.nix b/pkgs/development/rocq-modules/TypedExtraction/default.nix
index f59a9ee5e356..7c8743011b9c 100644
--- a/pkgs/development/rocq-modules/TypedExtraction/default.nix
+++ b/pkgs/development/rocq-modules/TypedExtraction/default.nix
@@ -10,10 +10,9 @@
 }:
 
 let
-  pname = "TypedExtraction";
+
   repo = "rocq-typed-extraction";
   owner = "peregrine-project";
-  domain = "github.com";
 
   inherit version;
   defaultVersion =
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8d682600afd0..4e4bce94633a 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -59,7 +59,6 @@
 let
 
   majorVersion = lib.versions.major version;
-  minorVersion = lib.versions.minor version;
 
   pname = "nodejs-slim";
 
diff --git a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
index 4e675d91d22f..8b9d69b9430d 100644
--- a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
+++ b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
@@ -18,8 +18,6 @@
 
 let
 
-  minSdkVersion = stdenv.targetPlatform.minSdkVersion or "9.0";
-
 in
 
 rec {
diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 1729ecaed4be..0743e5ec11f7 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -69,7 +69,6 @@ gcc14Stdenv.mkDerivation (finalAttrs: {
         toUpper
         splitString
         last
-        listToAttrs
         pipe
         ;
       inherit (builtins) map;
diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index d368e6954102..8c0505c0bf01 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  moduleDir = "lib/modules/${kernel.modDirVersion}/kernel/drivers/hid";
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hid-fanatecff";
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 03b32b17ba74..806c0de361be 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -114,7 +114,6 @@ lib.makeOverridable (
       getAttr
       optional
       optionals
-      optionalString
       maintainers
       teams
       platforms
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cb5befcab839..c19181590b69 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -347,17 +347,7 @@ lib.makeOverridable (
                 Certain arguments must be evaluated lazily; so that only the output(s) depend on them.
                 Original reproducer / simplified use case:
               */
-              versionDoesNotDependOnPatchesEtcNixOS =
-                builtins.seq
-                  (nixos (
-                    { config, pkgs, ... }:
-                    {
-                      boot.kernelPatches = [
-                        (builtins.seq config.boot.kernelPackages.kernel.version { patch = pkgs.emptyFile; })
-                      ];
-                    }
-                  )).config.boot.kernelPackages.kernel.outPath
-                  emptyFile;
+
               versionDoesNotDependOnPatchesEtc =
                 builtins.seq
                   (import ./generic.nix args' (
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index 3bdb9104c5e7..7c57d3cde930 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -28,13 +28,6 @@ let
     hash = "sha256-N/YA8r7zxegwAUcFlWiyouQKetbMxlzpQlVtSUKcxmc=";
   };
 
-  linkerFile =
-    {
-      x86_64-linux = "ld-linux-x86-64";
-      i686-linux = "ld-linux";
-    }
-    .${buildPlatform.system};
-
 in
 bash.runCommand "${pname}-${version}"
   {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
index ceda1c11b9c6..309ee9f62b92 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
@@ -22,13 +22,6 @@ let
   version = "unstable-2024-07-07";
   rev = "ea3900f6d5e71776c5cfabcabee317652e3a19ee";
 
-  arch =
-    {
-      i686-linux = "x86";
-      x86_64-linux = "x86_64";
-    }
-    .${buildPlatform.system};
-
   tccTarget =
     {
       i686-linux = "I386";
diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
index efcee72117a9..c3ab2e3459cf 100644
--- a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
+++ b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
@@ -8,10 +8,6 @@
 let
   libconfig = formats.libconfig { };
 
-  include_expr = {
-    val = 1;
-  };
-
   include_file = writeText "libconfig-test-include" ''
     val=1;
   '';
diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index e432fc366296..5eb9c6d56960 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -188,7 +188,7 @@ in
 
   search-guard =
     let
-      majorVersion = lib.head (builtins.splitVersion esVersion);
+
     in
     esPlugin rec {
       pluginName = "search-guard";
diff --git a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
index 2252288d1f23..61c95f7a4136 100644
--- a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
@@ -4,7 +4,7 @@
 let
   inherit (pkgs) runCommand;
   # splicing doesn't seem to work right here
-  inherit (pkgs.buildPackages) dumpnar rsync nukeReferences;
+  inherit (pkgs.buildPackages) dumpnar nukeReferences;
 
   unpacked =
     let
diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index f47abe246446..f7b5d67e766b 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -7,14 +7,6 @@
 let
   inherit (pkgs) buildEnv;
 
-  testingThrow = expr: {
-    expr = (builtins.tryEval (builtins.seq expr "didn't throw"));
-    expected = {
-      success = false;
-      value = false;
-    };
-  };
-
   tests-name = {
     testNameFromNameArg = {
       expr =
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fe00383b5af6..954eb4199f8c 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -154,7 +154,7 @@ let
     }:
     let
       stackClashStr = "Stack clash protection: yes";
-      expectFailureClause = lib.optionalString expectFailure " && echo 'ERROR: Expected hardening-check to fail, but it passed!' >&2 && false";
+
     in
     runCommandCC "check-test-bin"
       {
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index b41d4434de92..9cac72da0c3a 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -476,20 +476,6 @@ let
         }
       ) { };
 
-      package-stub-disabled-finalAttrs = pkgs.python3Packages.callPackage (
-        {
-          buildPythonPackage,
-          emptyDirectory,
-        }:
-        buildPythonPackage (finalAttrs: {
-          pname = "python-package-stub";
-          version = "0.1.0";
-          pyproject = true;
-          src = emptyDirectory;
-          disabled = true;
-        })
-      ) { };
-
       package-stub-unsupportedPython = pkgs.python3Packages.callPackage (
         {
           buildPythonPackage,
@@ -504,20 +490,6 @@ let
         }
       ) { };
 
-      package-stub-unsupportedPython-finalAttrs = pkgs.python3Packages.callPackage (
-        {
-          buildPythonPackage,
-          emptyDirectory,
-        }:
-        buildPythonPackage (finalAttrs: {
-          pname = "python-package-stub";
-          version = "0.1.0";
-          pyproject = true;
-          src = emptyDirectory;
-          meta.problems.unsupportedPython = { };
-        })
-      ) { };
-
       applyOverridePythonAttrs =
         p:
         p.overridePythonAttrs (previousAttrs: {
diff --git a/pkgs/test/problems/cases/allow-broken-predicate-match/default.nix b/pkgs/test/problems/cases/allow-broken-predicate-match/default.nix
index df18d357e1e8..e9fbcf3644d8 100644
--- a/pkgs/test/problems/cases/allow-broken-predicate-match/default.nix
+++ b/pkgs/test/problems/cases/allow-broken-predicate-match/default.nix
@@ -1,6 +1,6 @@
 { nixpkgs }:
 let
-  lib = pkgs.lib;
+
   pkgs = import nixpkgs {
     system = "x86_64-linux";
     overlays = [ ];
diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 449c8f844931..f646ee4167f8 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -17,8 +17,7 @@ let
   broken = lib.addMetaAttrs { broken = true; };
   skipTests = pkg: old: { doCheck = false; };
   # debugging
-  showLibs = pkg: old: { preCheck = "echo $CHEZSCHEMELIBDIRS"; };
-  runTests = pkg: old: { doCheck = true; };
+
   brokenOnAarch64 = _: lib.addMetaAttrs { broken = stdenv.hostPlatform.isAarch64; };
   brokenOnDarwin = lib.addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 439c25c9d95e..0077f7551cb1 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -17,10 +17,7 @@ let
   ];
   # these GPU families are partially supported upstream, they are also tricky to build in nixpkgs
   # volunteers with specific hardware needed to build and test these package variants
-  additionalGPUFamilies = [
-    "ascend"
-    "tpu"
-  ];
+
   defaultSupport = builtins.listToAttrs (
     # apple can only build on darwin, and it can't build everything else, and vice versa
     map (gpu: {
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index b13dd6c3eec3..70c2091cfedd 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -67,12 +67,6 @@ let
   version = year; # keep names simple for now
 
   # detect and stop redundant rebuilds that may occur when building new fixed hashes
-  assertFixedHash =
-    name: src:
-    if !useFixedHashes || src ? outputHash then
-      src
-    else
-      throw "The TeX Live package '${src.pname}' must have a fixed hash before building '${name}'.";
 
   # list of packages whose binaries are built in core, core-big
   # generated manually by inspecting ${core}/bin

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 02:07:06 +0000
Message-ID: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
In-Reply-To: <514611@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611/commits/aaf956a540a908e02902f28ab29a248853ef58f6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset/default.nix                       |   2 -
 lib/filesystem.nix                            |   1 -
 lib/meta.nix                                  |   1 -
 lib/network/internal.nix                      |   3 +-
 lib/options.nix                               |   2 +-
 lib/tests/misc.nix                            |   3 +-
 lib/tests/modules/deferred-module-error.nix   |   6 -
 lib/tests/modules/deferred-module.nix         |   3 +-
 lib/tests/modules/disable-module-bad-key.nix  |  11 -
 lib/tests/modules/types-attrTag.nix           |   1 -
 .../scripts/check-hydra-by-maintainer.nix     |   1 -
 .../scripts/update-ruby-packages.checks.nix   |   3 -
 nixos/lib/testing/call-test.nix               |   2 +-
 nixos/lib/testing/interactive.nix             |   2 +-
 nixos/modules/config/nix-channel.nix          |   1 -
 nixos/modules/config/nix-remote-build.nix     |   1 -
 nixos/modules/config/stub-ld.nix              |   1 -
 nixos/modules/config/users-groups.nix         |   4 -
 nixos/modules/hardware/network/b43.nix        |   4 -
 nixos/modules/misc/documentation.nix          |   1 -
 nixos/modules/programs/bat.nix                |   1 -
 nixos/modules/security/acme/default.nix       |   2 -
 nixos/modules/security/apparmor/includes.nix  |   2 +-
 nixos/modules/security/apparmor/profiles.nix  |   3 -
 nixos/modules/services/amqp/rabbitmq.nix      |   2 -
 .../modules/services/audio/networkaudiod.nix  |   1 -
 nixos/modules/services/audio/tts.nix          |   1 -
 nixos/modules/services/backup/btrbk.nix       |   1 -
 .../modules/services/cluster/hadoop/hbase.nix |   1 -
 .../hercules-ci-agent/common.nix              |   2 -
 .../hercules-ci-agent/default.nix             |   2 +-
 .../modules/services/databases/cassandra.nix  |   2 -
 .../modules/services/databases/influxdb2.nix  |  76 +--
 .../modules/services/databases/postgresql.nix |  13 -
 .../gnome/gnome-browser-connector.nix         |   1 -
 nixos/modules/services/games/armagetronad.nix |   1 -
 nixos/modules/services/games/teeworlds.nix    |   1 -
 nixos/modules/services/logging/logstash.nix   |   1 -
 nixos/modules/services/mail/exim.nix          |   2 -
 nixos/modules/services/mail/schleuder.nix     |   1 -
 nixos/modules/services/matrix/pantalaimon.nix |   1 -
 nixos/modules/services/misc/klipper.nix       |   1 -
 nixos/modules/services/misc/moonraker.nix     |   1 -
 nixos/modules/services/misc/packagekit.nix    |   1 -
 nixos/modules/services/misc/tabby.nix         |   1 -
 .../services/monitoring/metricbeat.nix        |   1 -
 .../services/monitoring/parsedmarc.nix        |   1 -
 .../monitoring/prometheus/exporters/bird.nix  |   1 -
 .../prometheus/exporters/deluge.nix           |   2 +-
 .../monitoring/prometheus/exporters/ipmi.nix  |   1 -
 .../monitoring/prometheus/exporters/kafka.nix |   1 -
 .../prometheus/exporters/klipper.nix          |   2 -
 .../prometheus/exporters/mysqld.nix           |   1 -
 .../prometheus/exporters/nvidia-gpu.nix       |   1 -
 .../prometheus/exporters/php-fpm.nix          |   1 -
 .../prometheus/exporters/scaphandre.nix       |   1 -
 .../prometheus/exporters/script.nix           |   1 -
 .../services/monitoring/zabbix-agent.nix      |   3 -
 .../services/monitoring/zabbix-proxy.nix      |   1 -
 .../services/monitoring/zabbix-server.nix     |   1 -
 .../services/network-filesystems/davfs2.nix   |   2 -
 .../network-filesystems/openafs/server.nix    |   4 -
 nixos/modules/services/networking/biboumi.nix |   1 -
 .../services/networking/birdwatcher.nix       |  94 ++-
 nixos/modules/services/networking/bitlbee.nix |   1 -
 .../services/networking/cloudflare-ddns.nix   |   2 -
 .../services/networking/ghostunnel.nix        |   4 -
 nixos/modules/services/networking/go-camo.nix |   1 -
 .../services/networking/https-dns-proxy.nix   |   1 -
 nixos/modules/services/networking/iwd.nix     |   1 -
 .../modules/services/networking/libreswan.nix |   3 -
 .../services/networking/mtr-exporter.nix      |   2 -
 nixos/modules/services/networking/nncp.nix    |   2 -
 .../services/networking/pdns-recursor.nix     |  25 -
 .../modules/services/networking/quicktun.nix  |   2 -
 .../networking/scion/scion-ip-gateway.nix     |   1 -
 .../networking/wireguard-networkd.nix         |   1 -
 nixos/modules/services/search/typesense.nix   |   1 -
 .../services/system/kerberos/default.nix      |   2 +-
 nixos/modules/services/torrent/bitmagnet.nix  |   1 -
 .../services/torrent/torrentstream.nix        |   1 -
 .../modules/services/video/go2rtc/default.nix |   1 -
 nixos/modules/services/web-apps/actual.nix    |   1 -
 nixos/modules/services/web-apps/cook-cli.nix  |   4 -
 nixos/modules/services/web-apps/dokuwiki.nix  |   2 +-
 nixos/modules/services/web-apps/drupal.nix    |   1 -
 nixos/modules/services/web-apps/gancio.nix    |   1 -
 .../services/web-apps/meme-bingo-web.nix      |   1 -
 nixos/modules/services/web-apps/miniflux.nix  |   1 -
 nixos/modules/services/web-apps/moodle.nix    |   2 -
 nixos/modules/services/web-apps/movim.nix     |  15 +-
 .../services/web-apps/open-web-calendar.nix   |   2 -
 .../services/web-apps/plantuml-server.nix     |   1 -
 .../services/web-apps/porn-vault/default.nix  |   4 -
 nixos/modules/services/web-apps/rimgo.nix     |   1 -
 .../modules/services/web-apps/szurubooru.nix  |   1 -
 .../modules/services/web-apps/writefreely.nix |   1 -
 .../web-servers/lighttpd/collectd.nix         |   1 -
 .../web-servers/nginx/tailscale-auth.nix      |   1 -
 .../services/x11/window-managers/default.nix  |   2 +-
 nixos/modules/system/activation/lib-test.nix  |   1 -
 nixos/modules/system/boot/systemd/user.nix    |   3 -
 nixos/tests/calibre-web.nix                   |   1 -
 nixos/tests/cassandra.nix                     |   1 -
 nixos/tests/chromadb.nix                      |   4 -
 nixos/tests/common/auto.nix                   |   1 -
 nixos/tests/dublin-traceroute.nix             |  13 -
 nixos/tests/gitlab/gitlab.nix                 |   2 -
 nixos/tests/google-oslogin/server.nix         |   1 -
 nixos/tests/grafana/basic.nix                 |   2 +-
 nixos/tests/grafana/provision/default.nix     |   2 +-
 nixos/tests/intune.nix                        |   3 -
 nixos/tests/libuiohook.nix                    |   3 -
 nixos/tests/lomiri-camera-app.nix             |  73 +-
 nixos/tests/matrix/dendrite.nix               |   1 -
 nixos/tests/matter-server.nix                 |   4 -
 nixos/tests/minio.nix                         |   3 -
 nixos/tests/nats.nix                          |  48 +-
 nixos/tests/nebula/reload.nix                 |   1 -
 nixos/tests/nixops/default.nix                |   2 +-
 .../nixops/legacy/base-configuration.nix      |   1 -
 nixos/tests/pam/pam-file-contents.nix         |   3 -
 nixos/tests/pgbackrest/sftp.nix               |   1 -
 nixos/tests/sftpgo.nix                        |   3 -
 nixos/tests/signal-desktop.nix                |   3 -
 nixos/tests/tinc/default.nix                  |   2 -
 nixos/tests/vscode-remote-ssh.nix             |   2 +-
 nixos/tests/web-apps/immich-public-proxy.nix  |   2 +-
 nixos/tests/windmill/default.nix              |   2 +-
 .../editors/android-studio/common.nix         |   1 -
 .../elisp-packages/elpa-devel-packages.nix    |   4 -
 .../applications/editors/sublime/3/common.nix |   3 -
 .../graphics/gimp/plugins/default.nix         |   2 -
 .../applications/misc/sweethome3d/editors.nix |   2 -
 .../networking/browsers/chromium/common.nix   |  12 -
 .../networking/charles/default.nix            |   2 +-
 .../networking/cluster/helm/wrapper.nix       |   3 -
 pkgs/build-support/agda/default.nix           |   1 -
 pkgs/build-support/appimage/default.nix       |   2 +-
 .../bintools-wrapper/default.nix              |   1 -
 pkgs/build-support/build-typst-package.nix    |   2 +-
 pkgs/build-support/cc-wrapper/default.nix     |   5 +-
 pkgs/build-support/docker/examples.nix        |   1 -
 .../dotnet/build-dotnet-module/default.nix    |   1 -
 pkgs/build-support/fetchtorrent/default.nix   |  25 -
 pkgs/build-support/fetchtorrent/tests.nix     |  10 -
 pkgs/build-support/fetchzip/default.nix       |   2 +-
 pkgs/build-support/nix-gitignore/default.nix  |   4 -
 .../node/import-npm-lock/default.nix          |   1 -
 .../pkg-config-wrapper/default.nix            |   1 -
 pkgs/build-support/release/default.nix        |   1 -
 pkgs/build-support/rocq/extra-lib-common.nix  |   1 -
 .../build-rust-crate/test/brotli-crates.nix   |  14 -
 .../build-rust-crate/test/rcgen-crates.nix    |   2 +-
 pkgs/build-support/vm/test.nix                |   1 -
 pkgs/build-support/writers/test.nix           |   1 -
 pkgs/by-name/ae/aeron/package.nix             | 644 ------------------
 pkgs/by-name/an/ansel/package.nix             |  16 -
 pkgs/by-name/ap/apkeditor/package.nix         |   2 +-
 pkgs/by-name/as/astc-encoder/package.nix      |   3 -
 pkgs/by-name/bl/blitz/package.nix             |   2 +-
 pkgs/by-name/ce/celestegame/celeste.nix       |   1 -
 pkgs/by-name/ce/celestegame/package.nix       |   1 -
 pkgs/by-name/ch/chez-racket/package.nix       |   2 -
 pkgs/by-name/df/dfmt/package.nix              |   1 -
 pkgs/by-name/dp/dprint/plugins/default.nix    |   1 -
 pkgs/by-name/fr/freetype/package.nix          |   2 +-
 pkgs/by-name/gs/gsm/package.nix               |   2 +-
 pkgs/by-name/hc/hci/package.nix               |   2 -
 pkgs/by-name/hp/hplip/package.nix             |   7 -
 pkgs/by-name/hy/hyprland/package.nix          |   1 -
 pkgs/by-name/ki/kicad/package.nix             |   5 -
 pkgs/by-name/li/libmikmod/package.nix         |   2 +-
 pkgs/by-name/lu/lugaru/package.nix            |   1 -
 pkgs/by-name/ma/magma/package.nix             |   2 +-
 pkgs/by-name/me/mesa_glu/package.nix          |   2 +-
 pkgs/by-name/mk/mkl/package.nix               |   1 -
 pkgs/by-name/mo/mobilizon/mix.nix             |   1 -
 pkgs/by-name/mv/mvnd/package.nix              |   1 -
 pkgs/by-name/on/onnxruntime/package.nix       |   1 -
 pkgs/by-name/op/openboard/package.nix         |   1 -
 .../or/oracle-instantclient/package.nix       |   2 +-
 pkgs/by-name/os/osmo-hnbgw/package.nix        |   4 -
 pkgs/by-name/os/osmo-hnodeb/package.nix       |   4 -
 pkgs/by-name/os/osmo-iuh/package.nix          |   4 -
 .../ov/OVMF-cloud-hypervisor/package.nix      |   5 -
 pkgs/by-name/pi/piped/package.nix             |   3 -
 pkgs/by-name/pr/protoc-gen-elixir/package.nix |   2 +-
 pkgs/by-name/pu/purescm/package.nix           |   1 -
 pkgs/by-name/pw/pwgen-secure/package.nix      |   2 +-
 pkgs/by-name/ra/ratchet/tests.nix             |   2 +-
 pkgs/by-name/sc/scopehal-apps/package.nix     |   1 -
 pkgs/by-name/so/solo5/package.nix             |   8 -
 pkgs/by-name/sq/squeezelite/package.nix       |   2 +-
 .../st/stable-diffusion-cpp/package.nix       |   1 -
 pkgs/by-name/te/teller/package.nix            |   1 -
 pkgs/by-name/uc/ucc/package.nix               |   2 -
 pkgs/by-name/xg/xgboost/package.nix           |   1 -
 pkgs/by-name/ze/zenn-cli/package.nix          |   3 -
 pkgs/by-name/zf/zfp/package.nix               |   1 -
 pkgs/desktops/xfce/mkXfceDerivation.nix       |   1 -
 .../beam-modules/build-erlang-mk.nix          |   1 -
 .../compilers/chicken/5/eggDerivation.nix     |   1 -
 .../compilers/crystal/build-package.nix       |   2 -
 .../compilers/dotnet/source/combine-deps.nix  |   3 -
 .../compilers/dotnet/source/default.nix       |   2 -
 .../compilers/dotnet/source/stage0.nix        |   2 +-
 .../factor-lang/mk-factor-application.nix     |   2 +-
 .../compilers/factor-lang/mk-vocab.nix        |   2 +-
 pkgs/development/compilers/gcc/all.nix        |   3 +-
 .../compilers/gcc/common/configure-flags.nix  |   1 -
 .../development/compilers/gcc/common/meta.nix |   2 -
 pkgs/development/compilers/gcc/default.nix    |   6 -
 .../compilers/gcc/patches/default.nix         |   1 -
 .../compilers/gerbil/gerbil-support.nix       |   1 -
 .../compilers/ghc/common-hadrian.nix          |   2 +-
 .../llvm/common/compiler-rt/default.nix       |   2 +-
 pkgs/development/compilers/ocaml/generic.nix  |   1 -
 .../compilers/swift/swiftpm2nix/support.nix   |   1 -
 .../coq-modules/TypedExtraction/default.nix   |   2 -
 .../coq-modules/mathcomp-analysis/default.nix |   2 +-
 .../coq-modules/mathcomp-tarjan/default.nix   |   2 +-
 .../coq-modules/metacoq/default.nix           |   2 +-
 .../coq-modules/metarocq/default.nix          |   2 +-
 .../haskell-modules/configuration-common.nix  |   2 +-
 .../haskell-modules/configuration-darwin.nix  |   2 +-
 .../configuration-ghc-9.10.x.nix              |   6 -
 .../configuration-ghc-9.16.x.nix              |   5 -
 .../configuration-ghc-9.4.x.nix               |   2 +-
 .../configuration-ghc-9.8.x.nix               |   7 -
 .../configuration-ghcjs-9.x.nix               |   4 -
 .../haskell-modules/generic-builder.nix       |   1 -
 .../interpreters/dhall/build-dhall-url.nix    |   4 -
 .../python/cpython/2.7/default.nix            |   2 -
 .../interpreters/python/cpython/default.nix   |   1 -
 .../python/mk-python-derivation.nix           |   2 -
 pkgs/development/libraries/ffmpeg/generic.nix |   1 -
 .../libraries/gtksourceview/4.x.nix           |   2 +-
 .../libraries/hyphen/dictionaries.nix         |   3 -
 .../libraries/intel-oneapi/default.nix        |   2 +-
 pkgs/development/libraries/opencv/4.x.nix     |   1 -
 .../science/math/suitesparse/default.nix      |   1 -
 pkgs/development/lisp-modules/nix-cl.nix      |  27 -
 pkgs/development/lisp-modules/packages.nix    |   9 -
 pkgs/development/lua-modules/lib.nix          |   1 -
 .../mobile/androidenv/examples/shell.nix      |   6 -
 .../python-modules/argostranslate/default.nix |   2 +-
 .../python-modules/jaxlib/default.nix         |   1 -
 .../python-modules/pixelmatch/default.nix     |   4 -
 .../python-modules/polars/default.nix         |   2 -
 .../python-modules/torch/source/default.nix   |   2 -
 .../python-modules/warp-lang/default.nix      |   1 -
 .../mathcomp-analysis/default.nix             |   2 +-
 .../build-managers/gradle/fetch-deps.nix      |   2 +-
 pkgs/development/web/nodejs/nodejs.nix        |   1 -
 .../darwin/by-name/io/iosSdkPkgs/package.nix  |   6 -
 .../linux/firmware/ath9k/default.nix          |   1 -
 pkgs/os-specific/linux/kernel/generic.nix     |  11 -
 .../tinycc/bootstrappable.nix                 |   7 -
 pkgs/os-specific/linux/nvidia-x11/default.nix |  14 -
 pkgs/pkgs-lib/formats.nix                     |   4 +-
 .../libconfig/test/comprehensive/default.nix  |   4 -
 pkgs/servers/search/elasticsearch/plugins.nix |  46 +-
 pkgs/stdenv/cygwin/make-bootstrap-tools.nix   |   2 +-
 pkgs/stdenv/generic/check-meta.nix            |   2 -
 pkgs/test/buildenv.nix                        |   8 -
 pkgs/test/cc-wrapper/hardening.nix            |   1 -
 pkgs/test/overriding.nix                      |  46 --
 pkgs/test/vim/default.nix                     |   6 -
 pkgs/tools/graphics/graphviz/default.nix      |   1 -
 pkgs/tools/misc/graylog/plugins.nix           |   2 -
 pkgs/tools/misc/hdf5/default.nix              |   2 +-
 .../package-management/akku/overrides.nix     |   5 -
 pkgs/tools/package-management/nix/default.nix |   5 -
 .../tools/security/ghidra/build-extension.nix |   2 +-
 pkgs/tools/system/nvtop/default.nix           |   4 -
 pkgs/top-level/haxe-packages.nix              |   6 -
 pkgs/top-level/linux-kernels.nix              |  14 -
 pkgs/top-level/perl-packages.nix              |   2 +-
 pkgs/top-level/release-cross.nix              |   1 -
 pkgs/top-level/release-lib.nix                |   3 -
 pkgs/top-level/release.nix                    |   1 -
 pkgs/top-level/variants.nix                   |  10 -
 283 files changed, 215 insertions(+), 1589 deletions(-)

diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
index 60b5913a6e86..6d3593f8f247 100644
--- a/lib/fileset/default.nix
+++ b/lib/fileset/default.nix
@@ -123,7 +123,6 @@ let
     pathExists
     seq
     typeOf
-    nixVersion
     ;
 
   inherit (lib.lists)
@@ -138,7 +137,6 @@ let
 
   inherit (lib.strings)
     isStringLike
-    versionOlder
     ;
 
   inherit (lib.filesystem)
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 5e31e8e2311c..9f05c05eb7cd 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -371,7 +371,6 @@ in
     let
       inherit (lib)
         concatMapAttrs
-        id
         makeScope
         recurseIntoAttrs
         removeSuffix
diff --git a/lib/meta.nix b/lib/meta.nix
index 3341caf0e0fb..3079f79f2f50 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -19,7 +19,6 @@ let
     isString
     match
     typeOf
-    elemAt
     ;
 
 in
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 2e439c15f16c..0acdf4aa3fa4 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -22,8 +22,7 @@ let
     the address. See RFC 4291.
   */
   ipv6Bits = 128;
-  ipv6Pieces = 8; # 'x:x:x:x:x:x:x:x'
-  ipv6PieceBits = 16; # One piece in range from 0 to 0xffff.
+  ipv6Pieces = 8; # 'x:x:x:x:x:x:x:x' # One piece in range from 0 to 0xffff.
   ipv6PieceMaxValue = 65535; # 2^16 - 1
 in
 let
diff --git a/lib/options.nix b/lib/options.nix
index 6191a876cdd4..accbb56ff34a 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -468,7 +468,7 @@ rec {
     : 3\. Function argument
   */
   mergeUniqueOption =
-    args@{
+    {
       message,
       # WARNING: the default merge function assumes that the definition is a valid (option) value. You MUST pass a merge function if the return value needs to be
       #   - type checked beyond what .check does (which should be very little; only on the value head; not attribute values, etc)
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f257d9953fc3..e2872dcafce9 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -51,7 +51,6 @@ let
     filter
     filterAttrs
     fix
-    fold
     foldAttrs
     foldl
     foldl'
@@ -4794,7 +4793,7 @@ runTests {
   # for sub-directories
   testPackagesFromDirectoryNestedScopes =
     let
-      inherit (lib) makeScope recurseIntoAttrs;
+      inherit (lib) makeScope;
       emptyScope = makeScope lib.callPackageWith (_: { });
     in
     {
diff --git a/lib/tests/modules/deferred-module-error.nix b/lib/tests/modules/deferred-module-error.nix
index aec15dc53495..2f74421b2da5 100644
--- a/lib/tests/modules/deferred-module-error.nix
+++ b/lib/tests/modules/deferred-module-error.nix
@@ -3,16 +3,10 @@ let
   inherit (lib)
     types
     mkOption
-    setDefaultModuleLocation
     evalModules
     ;
   inherit (types)
     deferredModule
-    lazyAttrsOf
-    submodule
-    str
-    raw
-    enum
     ;
 in
 {
diff --git a/lib/tests/modules/deferred-module.nix b/lib/tests/modules/deferred-module.nix
index 0b280b824674..e14afb54f213 100644
--- a/lib/tests/modules/deferred-module.nix
+++ b/lib/tests/modules/deferred-module.nix
@@ -1,12 +1,11 @@
 { lib, ... }:
 let
-  inherit (lib) types mkOption setDefaultModuleLocation;
+  inherit (lib) types mkOption;
   inherit (types)
     deferredModule
     lazyAttrsOf
     submodule
     str
-    raw
     enum
     ;
 in
diff --git a/lib/tests/modules/disable-module-bad-key.nix b/lib/tests/modules/disable-module-bad-key.nix
index a29a00e2e093..825f3b3139bf 100644
--- a/lib/tests/modules/disable-module-bad-key.nix
+++ b/lib/tests/modules/disable-module-bad-key.nix
@@ -1,15 +1,4 @@
 { lib, ... }:
-let
-  inherit (lib) mkOption types;
-
-  moduleWithKey =
-    { config, ... }:
-    {
-      config = {
-        enable = true;
-      };
-    };
-in
 {
   imports = [
     ./declare-enable.nix
diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
index f30c1fc904f8..d48badae391f 100644
--- a/lib/tests/modules/types-attrTag.nix
+++ b/lib/tests/modules/types-attrTag.nix
@@ -6,7 +6,6 @@
 }:
 let
   inherit (lib) mkOption types;
-  forceDeep = x: builtins.deepSeq x x;
   mergedSubOption = (options.merged.type.getSubOptions options.merged.loc).extensible;
 in
 {
diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 29e7d146456c..5e2f596118ff 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -70,7 +70,6 @@ pkgs.stdenvNoCC.mkDerivation {
     let
       # trying to only add spaces as necessary for optional args
       # with optStr don't need spaces between nix templating
-      optStr = cond: string: lib.optionalString cond "${string} ";
       args = [
         "hydra-check"
       ]
diff --git a/maintainers/scripts/update-ruby-packages.checks.nix b/maintainers/scripts/update-ruby-packages.checks.nix
index 8df808beae69..d08c695f0e1d 100644
--- a/maintainers/scripts/update-ruby-packages.checks.nix
+++ b/maintainers/scripts/update-ruby-packages.checks.nix
@@ -17,12 +17,9 @@ in
 let
   inherit (builtins)
     attrNames
-    concatStrings
     filter
-    genList
     isNull
     length
-    stringLength
     toJSON
     ;
   inherit (pkgs.lib)
diff --git a/nixos/lib/testing/call-test.nix b/nixos/lib/testing/call-test.nix
index b85cdaf49244..ee8d7d487f0d 100644
--- a/nixos/lib/testing/call-test.nix
+++ b/nixos/lib/testing/call-test.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption;
 
   unsafeGetAttrPosStringOr =
     default: name: value:
diff --git a/nixos/lib/testing/interactive.nix b/nixos/lib/testing/interactive.nix
index 959cf463160c..4088cc2abfc1 100644
--- a/nixos/lib/testing/interactive.nix
+++ b/nixos/lib/testing/interactive.nix
@@ -6,7 +6,7 @@
   ...
 }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption;
 in
 {
   options = {
diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index b05505687193..515c3795a9fe 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -9,7 +9,6 @@
 { config, lib, ... }:
 let
   inherit (lib)
-    mkDefault
     mkIf
     mkOption
     stringAfter
diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 928ed0c2c9b6..630c0f096ec1 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -15,7 +15,6 @@ let
     filter
     getVersion
     mkIf
-    mkMerge
     mkOption
     optional
     optionalString
diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
index 277ed7594566..2e61ad50a18c 100644
--- a/nixos/modules/config/stub-ld.nix
+++ b/nixos/modules/config/stub-ld.nix
@@ -7,7 +7,6 @@
 
 let
   inherit (lib)
-    optionalString
     mkOption
     types
     mkIf
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 56ff03aefec1..8291f55f37cb 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -11,10 +11,8 @@ let
     any
     attrNames
     attrValues
-    boolToString
     concatMap
     concatMapStringsSep
-    concatStrings
     elem
     filter
     filterAttrs
@@ -39,12 +37,10 @@ let
     mkRenamedOptionModule
     optional
     optionals
-    sort
     stringAfter
     stringLength
     trace
     types
-    versionOlder
     xor
     ;
 
diff --git a/nixos/modules/hardware/network/b43.nix b/nixos/modules/hardware/network/b43.nix
index 4ced90c29772..25ae5f14797b 100644
--- a/nixos/modules/hardware/network/b43.nix
+++ b/nixos/modules/hardware/network/b43.nix
@@ -4,10 +4,6 @@
   pkgs,
   ...
 }:
-let
-  kernelVersion = config.boot.kernelPackages.kernel.version;
-in
-
 {
 
   ###### interface
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index cefe69707a17..3fd6e126cc1c 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -17,7 +17,6 @@ let
     cleanSourceFilter
     concatMapStringsSep
     evalModules
-    filter
     functionArgs
     hasSuffix
     isAttrs
diff --git a/nixos/modules/programs/bat.nix b/nixos/modules/programs/bat.nix
index d3fe0096c13d..cbe6ac48e909 100644
--- a/nixos/modules/programs/bat.nix
+++ b/nixos/modules/programs/bat.nix
@@ -16,7 +16,6 @@ let
     mkOption
     mkPackageOption
     nameValuePair
-    optionalString
     types
     isBool
     boolToString
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index b5de6e9e8d94..dd610af0e183 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -8,7 +8,6 @@
 let
 
   cfg = config.security.acme;
-  opt = options.security.acme;
   user = if cfg.useRoot then "root" else "acme";
 
   # Used to calculate timer accuracy for coalescing
@@ -215,7 +214,6 @@ let
     let
       acmeServer = data.server;
       useDns = data.dnsProvider != null;
-      destPath = "/var/lib/acme/${cert}";
 
       # Minica and lego have a "feature" which replaces * with _. We need
       # to make this substitution to reference the output files from both programs.
diff --git a/nixos/modules/security/apparmor/includes.nix b/nixos/modules/security/apparmor/includes.nix
index 92f5aa8d66b2..4929681b56b7 100644
--- a/nixos/modules/security/apparmor/includes.nix
+++ b/nixos/modules/security/apparmor/includes.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  inherit (builtins) attrNames hasAttr isAttrs;
+  inherit (builtins) hasAttr isAttrs;
   inherit (lib) getLib;
   inherit (config.environment) etc;
   # Utility to generate an AppArmor rule
diff --git a/nixos/modules/security/apparmor/profiles.nix b/nixos/modules/security/apparmor/profiles.nix
index 8df70dfaa456..75011aabb13e 100644
--- a/nixos/modules/security/apparmor/profiles.nix
+++ b/nixos/modules/security/apparmor/profiles.nix
@@ -1,7 +1,4 @@
 { config, pkgs, ... }:
-let
-  apparmor = config.security.apparmor;
-in
 {
   config.security.apparmor.packages = [ pkgs.apparmor-profiles ];
 }
diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
index 254e6f500ede..b4913eab102e 100644
--- a/nixos/modules/services/amqp/rabbitmq.nix
+++ b/nixos/modules/services/amqp/rabbitmq.nix
@@ -7,8 +7,6 @@
 let
   cfg = config.services.rabbitmq;
 
-  inherit (builtins) concatStringsSep;
-
   config_file_content = lib.generators.toKeyValue { } cfg.configItems;
   config_file = pkgs.writeText "rabbitmq.conf" config_file_content;
 
diff --git a/nixos/modules/services/audio/networkaudiod.nix b/nixos/modules/services/audio/networkaudiod.nix
index 3f2842f63ceb..0d3ff3645c2f 100644
--- a/nixos/modules/services/audio/networkaudiod.nix
+++ b/nixos/modules/services/audio/networkaudiod.nix
@@ -5,7 +5,6 @@
   ...
 }:
 let
-  name = "networkaudiod";
   cfg = config.services.networkaudiod;
 in
 {
diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
index 554256e6d246..85457fc05839 100644
--- a/nixos/modules/services/audio/tts.nix
+++ b/nixos/modules/services/audio/tts.nix
@@ -99,7 +99,6 @@ in
         mapAttrs'
         nameValuePair
         optionalString
-        concatMapStringsSep
         escapeShellArgs
         ;
     in
diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 4b705b3fb88b..c44fc48836ce 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -11,7 +11,6 @@ let
     concatMapStringsSep
     concatStringsSep
     filterAttrs
-    flatten
     getAttr
     isAttrs
     literalExpression
diff --git a/nixos/modules/services/cluster/hadoop/hbase.nix b/nixos/modules/services/cluster/hadoop/hbase.nix
index fc5261a7268e..bccc47e29e94 100644
--- a/nixos/modules/services/cluster/hadoop/hbase.nix
+++ b/nixos/modules/services/cluster/hadoop/hbase.nix
@@ -6,7 +6,6 @@
 }:
 let
   cfg = config.services.hadoop;
-  hadoopConf = "${import ./conf.nix { inherit cfg pkgs lib; }}/";
   mkIfNotNull = x: lib.mkIf (x != null) x;
   # generic hbase role options
   hbaseRoleOption =
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
index 414483a85fe7..43f522c2aa82 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
@@ -13,8 +13,6 @@
 }:
 let
   inherit (lib)
-    filterAttrs
-    literalExpression
     mkIf
     mkOption
     mkRemovedOptionModule
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
index 20c5deb02e8e..2cbf44f9f3dc 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/default.nix
@@ -11,7 +11,7 @@
   ...
 }:
 let
-  inherit (lib) mkIf mkDefault;
+  inherit (lib) mkIf;
 
   cfg = config.services.hercules-ci-agent;
 
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 2161fc13ea59..7ddb083f6a10 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -9,7 +9,6 @@ let
   inherit (lib)
     concatStringsSep
     flip
-    literalMD
     literalExpression
     optionalAttrs
     optionals
@@ -19,7 +18,6 @@ let
     mkIf
     mkOption
     types
-    versionAtLeast
     ;
 
   cfg = config.services.cassandra;
diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index 2797a55a0023..b23516fef9ac 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -29,7 +29,6 @@ let
     optional
     subtractLists
     types
-    unique
     ;
 
   format = pkgs.formats.json { };
@@ -161,33 +160,27 @@ let
           description = "Buckets to provision in this organization.";
           default = { };
           type = types.attrsOf (
-            types.submodule (
-              bucketSubmod:
-              let
-                bucket = bucketSubmod.config._module.args.name;
-              in
-              {
-                options = {
-                  present = mkOption {
-                    description = "Whether to ensure that this bucket is present or absent.";
-                    type = types.bool;
-                    default = true;
-                  };
+            types.submodule (bucketSubmod: {
+              options = {
+                present = mkOption {
+                  description = "Whether to ensure that this bucket is present or absent.";
+                  type = types.bool;
+                  default = true;
+                };
 
-                  description = mkOption {
-                    description = "Optional description for the bucket.";
-                    default = null;
-                    type = types.nullOr types.str;
-                  };
+                description = mkOption {
+                  description = "Optional description for the bucket.";
+                  default = null;
+                  type = types.nullOr types.str;
+                };
 
-                  retention = mkOption {
-                    type = types.ints.unsigned;
-                    default = 0;
-                    description = "The duration in seconds for which the bucket will retain data (0 is infinite).";
-                  };
+                retention = mkOption {
+                  type = types.ints.unsigned;
+                  default = 0;
+                  description = "The duration in seconds for which the bucket will retain data (0 is infinite).";
                 };
-              }
-            )
+              };
+            })
           );
         };
 
@@ -386,28 +379,21 @@ in
             }
           '';
           type = types.attrsOf (
-            types.submodule (
-              userSubmod:
-              let
-                user = userSubmod.config._module.args.name;
-                org = userSubmod.config.org;
-              in
-              {
-                options = {
-                  present = mkOption {
-                    description = "Whether to ensure that this user is present or absent.";
-                    type = types.bool;
-                    default = true;
-                  };
+            types.submodule (userSubmod: {
+              options = {
+                present = mkOption {
+                  description = "Whether to ensure that this user is present or absent.";
+                  type = types.bool;
+                  default = true;
+                };
 
-                  passwordFile = mkOption {
-                    description = "Password for the user. If unset, the user will not be able to log in until a password is set by an operator! Don't use a file from the nix store!";
-                    default = null;
-                    type = types.nullOr types.path;
-                  };
+                passwordFile = mkOption {
+                  description = "Password for the user. If unset, the user will not be able to log in until a password is set by an operator! Don't use a file from the nix store!";
+                  default = null;
+                  type = types.nullOr types.path;
                 };
-              }
-            )
+              };
+            })
           );
         };
       };
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 2040d2be5bb1..5508edbde283 100644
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
@@ -645,16 +642,6 @@ in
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
         base =
           # XXX Don't forget to keep `defaultText` of `services.postgresql.package` up to date!
           if versionAtLeast config.system.stateVersion "25.11" then
diff --git a/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix b/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
index 17c1dd9045e8..30bb7375cb20 100644
--- a/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-browser-connector.nix
@@ -9,7 +9,6 @@ let
   inherit (lib)
     mkEnableOption
     mkIf
-    mkRenamedOptionModule
     teams
     ;
 in
diff --git a/nixos/modules/services/games/armagetronad.nix b/nixos/modules/services/games/armagetronad.nix
index 17e449beb547..0066e7fc41f6 100644
--- a/nixos/modules/services/games/armagetronad.nix
+++ b/nixos/modules/services/games/armagetronad.nix
@@ -16,7 +16,6 @@ let
     mapAttrsToList
     filterAttrs
     unique
-    recursiveUpdate
     types
     ;
 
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
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 1bf3e6f81eaa..738deef6366f 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -6,7 +6,6 @@
 }:
 let
   cfg = config.services.logstash;
-  ops = lib.optionalString;
   verbosityFlag = "--log.level " + cfg.logLevel;
 
   logstashConf = pkgs.writeText "logstash.conf" ''
diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index 56b29a311497..572c5a4bb324 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -7,10 +7,8 @@
 
 let
   inherit (lib)
-    literalExpression
     mkIf
     mkOption
-    singleton
     types
     mkPackageOption
     ;
diff --git a/nixos/modules/services/mail/schleuder.nix b/nixos/modules/services/mail/schleuder.nix
index 0697eb4407d1..d174d81df6b7 100644
--- a/nixos/modules/services/mail/schleuder.nix
+++ b/nixos/modules/services/mail/schleuder.nix
@@ -9,7 +9,6 @@ let
   settingsFormat = pkgs.formats.yaml { };
   postfixMap =
     entries: lib.concatStringsSep "\n" (lib.mapAttrsToList (name: value: "${name} ${value}") entries);
-  writePostfixMap = name: entries: pkgs.writeText name (postfixMap entries);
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
 
diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 78bd208ca1b6..1b1dd1d1a75b 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -301,7 +301,6 @@ in
 
     environment.systemPackages =
       let
-        default = a: b: if a != null then a else b;
         genconf = pkgs.klipper-genconf.override {
           klipper = cfg.package;
         };
diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 639f9798a627..f4a280d58247 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -8,7 +8,6 @@
 let
   cfg = config.services.moonraker;
   pkg = cfg.package;
-  opt = options.services.moonraker;
   format = pkgs.formats.ini {
     # https://github.com/NixOS/nixpkgs/pull/121613#issuecomment-885241996
     listToValue =
diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
index d55f736b3bed..8e4b5ce1de2d 100644
--- a/nixos/modules/services/misc/packagekit.nix
+++ b/nixos/modules/services/misc/packagekit.nix
@@ -13,7 +13,6 @@ let
     mkOption
     mkIf
     mkRemovedOptionModule
-    types
     listToAttrs
     recursiveUpdate
     ;
diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index dce695d6fd2e..8f787f229036 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -8,7 +8,6 @@ let
   inherit (lib) types mkRemovedOptionModule;
 
   cfg = config.services.tabby;
-  format = pkgs.formats.toml { };
   tabbyPackage = cfg.package.override {
     inherit (cfg) acceleration;
   };
diff --git a/nixos/modules/services/monitoring/metricbeat.nix b/nixos/modules/services/monitoring/metricbeat.nix
index c8e2f4c7773c..b3ff2ce85910 100644
--- a/nixos/modules/services/monitoring/metricbeat.nix
+++ b/nixos/modules/services/monitoring/metricbeat.nix
@@ -8,7 +8,6 @@
 let
   inherit (lib)
     attrValues
-    literalExpression
     mkEnableOption
     mkPackageOption
     mkIf
diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index 4e52894b6425..ea3bb4ea2b52 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -33,7 +33,6 @@ let
     isAttrs
     isString
     isInt
-    isList
     typeOf
     hashString
     ;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/bird.nix b/nixos/modules/services/monitoring/prometheus/exporters/bird.nix
index 78174385d0d0..8f4c34ceaaee 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/bird.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/bird.nix
@@ -12,7 +12,6 @@ let
     mkOption
     types
     concatStringsSep
-    singleton
     ;
 in
 {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix b/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
index 939d2bcf3b7b..57985b699c7b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
@@ -7,7 +7,7 @@
 
 let
   cfg = config.services.prometheus.exporters.deluge;
-  inherit (lib) mkOption types concatStringsSep;
+  inherit (lib) mkOption types;
 in
 {
   port = 9354;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
index 57ee1e9b2a21..6b936696077e 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/ipmi.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.ipmi";
   cfg = config.services.prometheus.exporters.ipmi;
   inherit (lib)
     mkOption
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
index ebe17e08aeac..0792b8c84dde 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/kafka.nix
@@ -12,7 +12,6 @@ let
     mkOption
     mkMerge
     types
-    concatStringsSep
     ;
 in
 {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
index 2d38a5023a0f..b3a0c46657ac 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/klipper.nix
@@ -13,10 +13,8 @@ let
     mkIf
     types
     concatStringsSep
-    any
     optionalString
     ;
-  moonraker = config.services.moonraker;
 in
 {
   port = 9101;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
index e1015b3ce764..baa5f7a4890d 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
@@ -12,7 +12,6 @@ let
     mkOption
     mkIf
     mkForce
-    cli
     concatStringsSep
     optionalString
     escapeShellArgs
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
index bf3d6ffa8ec9..ad70f3e90ccd 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
@@ -8,7 +8,6 @@
 let
   cfg = config.services.prometheus.exporters.nvidia-gpu;
   inherit (lib)
-    types
     concatStringsSep
     ;
 in
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix b/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
index e93ccf50ac6d..8b071ab47c45 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/php-fpm.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.php-fpm";
   cfg = config.services.prometheus.exporters.php-fpm;
 in
 {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix b/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix
index a3dadccfda19..fee0103b95ab 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/scaphandre.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-  logPrefix = "services.prometheus.exporter.scaphandre";
   cfg = config.services.prometheus.exporters.scaphandre;
 in
 {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/script.nix b/nixos/modules/services/monitoring/prometheus/exporters/script.nix
index 2658c27c720d..561ecf38573a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/script.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/script.nix
@@ -10,7 +10,6 @@ let
   cfg = config.services.prometheus.exporters.script;
   inherit (lib)
     mkOption
-    types
     literalExpression
     concatStringsSep
     ;
diff --git a/nixos/modules/services/monitoring/zabbix-agent.nix b/nixos/modules/services/monitoring/zabbix-agent.nix
index c93d0d8c37bb..ebfb12867e35 100644
--- a/nixos/modules/services/monitoring/zabbix-agent.nix
+++ b/nixos/modules/services/monitoring/zabbix-agent.nix
@@ -9,7 +9,6 @@ let
   cfg = config.services.zabbixAgent;
 
   inherit (lib)
-    mkDefault
     mkEnableOption
     mkPackageOption
     mkIf
@@ -18,9 +17,7 @@ let
     ;
   inherit (lib)
     attrValues
-    concatMapStringsSep
     literalExpression
-    optionalString
     types
     ;
   inherit (lib.generators) toKeyValue;
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 29578cfb14ee..6f1c8f87dbbf 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -22,7 +22,6 @@ let
     ;
   inherit (lib)
     attrValues
-    concatMapStringsSep
     getName
     literalExpression
     optional
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index 50a33d26d827..e4f4e3b82930 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -22,7 +22,6 @@ let
     ;
   inherit (lib)
     attrValues
-    concatMapStringsSep
     getName
     literalExpression
     optional
diff --git a/nixos/modules/services/network-filesystems/davfs2.nix b/nixos/modules/services/network-filesystems/davfs2.nix
index 2a1460a8eef0..8f6e0b47ffcc 100644
--- a/nixos/modules/services/network-filesystems/davfs2.nix
+++ b/nixos/modules/services/network-filesystems/davfs2.nix
@@ -8,7 +8,6 @@
 let
   inherit (lib.attrsets) optionalAttrs;
   inherit (lib.generators) toINIWithGlobalSection;
-  inherit (lib.lists) optional;
   inherit (lib.modules) mkIf mkRemovedOptionModule;
   inherit (lib.options) literalExpression mkEnableOption mkOption;
   inherit (lib.strings) escape;
@@ -16,7 +15,6 @@ let
     attrsOf
     bool
     int
-    lines
     oneOf
     str
     submodule
diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
index 43370bea3809..415d546c40ac 100644
--- a/nixos/modules/services/network-filesystems/openafs/server.nix
+++ b/nixos/modules/services/network-filesystems/openafs/server.nix
@@ -66,10 +66,6 @@ let
     else
       null;
 
-  buCellServDB = pkgs.writeText "backup-cellServDB-${cfg.cellName}" (
-    mkCellServDB cfg.roles.backup.cellServDB
-  );
-
   useBuCellServDB = (cfg.roles.backup.cellServDB != { }) && (!cfg.roles.backup.enableFabs);
 
   cfg = config.services.openafsServer;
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
index a136b4d08abb..226e34777a2b 100644
--- a/nixos/modules/services/networking/birdwatcher.nix
+++ b/nixos/modules/services/networking/birdwatcher.nix
@@ -76,56 +76,52 @@ in
     };
   };
 
-  config =
-    let
-      flagsStr = lib.escapeShellArgs cfg.flags;
-    in
-    lib.mkIf cfg.enable {
-      environment.etc."birdwatcher/birdwatcher.conf".source = pkgs.writeTextFile {
-        name = "birdwatcher.conf";
-        text = cfg.settings;
-      };
-      systemd.services = {
-        birdwatcher = {
-          wants = [ "network.target" ];
-          after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
-          description = "Birdwatcher";
-          serviceConfig = {
-            Type = "simple";
-            Restart = "on-failure";
-            RestartSec = 15;
-            ExecStart = "${cfg.package}/bin/birdwatcher";
-            StateDirectoryMode = "0700";
-            UMask = "0117";
-            NoNewPrivileges = true;
-            ProtectSystem = "strict";
-            PrivateTmp = true;
-            PrivateDevices = true;
-            ProtectHostname = true;
-            ProtectClock = true;
-            ProtectKernelTunables = true;
-            ProtectKernelModules = true;
-            ProtectKernelLogs = true;
-            ProtectControlGroups = true;
-            RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
-            LockPersonality = true;
-            MemoryDenyWriteExecute = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            PrivateMounts = true;
-            SystemCallArchitectures = "native";
-            SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
-            BindReadOnlyPaths = [
-              "-/etc/resolv.conf"
-              "-/etc/nsswitch.conf"
-              "-/etc/ssl/certs"
-              "-/etc/static/ssl/certs"
-              "-/etc/hosts"
-              "-/etc/localtime"
-            ];
-          };
+  config = lib.mkIf cfg.enable {
+    environment.etc."birdwatcher/birdwatcher.conf".source = pkgs.writeTextFile {
+      name = "birdwatcher.conf";
+      text = cfg.settings;
+    };
+    systemd.services = {
+      birdwatcher = {
+        wants = [ "network.target" ];
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        description = "Birdwatcher";
+        serviceConfig = {
+          Type = "simple";
+          Restart = "on-failure";
+          RestartSec = 15;
+          ExecStart = "${cfg.package}/bin/birdwatcher";
+          StateDirectoryMode = "0700";
+          UMask = "0117";
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          PrivateTmp = true;
+          PrivateDevices = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          PrivateMounts = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
+          BindReadOnlyPaths = [
+            "-/etc/resolv.conf"
+            "-/etc/nsswitch.conf"
+            "-/etc/ssl/certs"
+            "-/etc/static/ssl/certs"
+            "-/etc/hosts"
+            "-/etc/localtime"
+          ];
         };
       };
     };
+  };
 }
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
diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index 438794dc5dd7..183ead4a0f0c 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -9,7 +9,6 @@ let
 
   boolToString = b: if b then "true" else "false";
   formatList = l: lib.concatStringsSep "," l;
-  formatDuration = d: d.String;
 in
 {
   options.services.cloudflare-ddns = {
@@ -266,7 +265,6 @@ in
           let
             toEnv = name: value: "${name}=\"${toString value}\"";
             toEnvList = name: value: "${name}=\"${formatList value}\"";
-            toEnvDuration = name: value: "${name}=\"${formatDuration value}\"";
             toEnvBool = name: value: "${name}=\"${boolToString value}\"";
             toEnvMaybe =
               pred: name: value:
diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
index ea087d699e70..72d1494632ea 100644
--- a/nixos/modules/services/networking/ghostunnel.nix
+++ b/nixos/modules/services/networking/ghostunnel.nix
@@ -7,17 +7,13 @@
 let
   inherit (lib)
     attrValues
-    concatMap
     concatStringsSep
     escapeShellArg
-    literalExpression
-    mapAttrs'
     mkDefault
     mkEnableOption
     mkPackageOption
     mkIf
     mkOption
-    nameValuePair
     optional
     types
     ;
diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
index 3bf4687895f2..d360b0cc6eed 100644
--- a/nixos/modules/services/networking/go-camo.nix
+++ b/nixos/modules/services/networking/go-camo.nix
@@ -11,7 +11,6 @@ let
     mkOption
     mkEnableOption
     mkIf
-    mkMerge
     types
     optionalString
     ;
diff --git a/nixos/modules/services/networking/https-dns-proxy.nix b/nixos/modules/services/networking/https-dns-proxy.nix
index 4e8f81888cc2..1d735c906d10 100644
--- a/nixos/modules/services/networking/https-dns-proxy.nix
+++ b/nixos/modules/services/networking/https-dns-proxy.nix
@@ -9,7 +9,6 @@ let
   inherit (lib)
     concatStringsSep
     mkEnableOption
-    mkIf
     mkOption
     types
     ;
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index cf8ff650eea0..6da0c2ae424c 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -11,7 +11,6 @@ let
     mkPackageOption
     mkIf
     mkOption
-    types
     recursiveUpdate
     optionalAttrs
     ;
diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index 3db291411509..dfa28c80bfca 100644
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
diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
index e7c8bea4499b..f82a982fd7c7 100644
--- a/nixos/modules/services/networking/mtr-exporter.nix
+++ b/nixos/modules/services/networking/mtr-exporter.nix
@@ -9,7 +9,6 @@ let
   inherit (lib)
     maintainers
     types
-    literalExpression
     escapeShellArg
     escapeShellArgs
     mkEnableOption
@@ -17,7 +16,6 @@ let
     mkRemovedOptionModule
     mkIf
     mkPackageOption
-    optionalString
     concatMapStrings
     concatStringsSep
     ;
diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
index 5ea42905d86a..12749d95bd41 100644
--- a/nixos/modules/services/networking/nncp.nix
+++ b/nixos/modules/services/networking/nncp.nix
@@ -11,8 +11,6 @@ let
   programCfg = config.programs.nncp;
   callerCfg = config.services.nncp.caller;
   daemonCfg = config.services.nncp.daemon;
-  settingsFormat = pkgs.formats.json { };
-  jsonCfgFile = settingsFormat.generate "nncp.json" programCfg.settings;
   pkg = programCfg.package;
 in
 {
diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index bed9eb636086..fae112ab4986 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -11,31 +11,6 @@ let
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
-
-  serialize =
-    val:
-    with types;
-    if str.check val then
-      val
-    else if int.check val then
-      toString val
-    else if path.check val then
-      toString val
-    else if bool.check val then
-      boolToYesNo val
-    else if builtins.isList val then
-      (concatMapStringsSep "," serialize val)
-    else
-      "";
 
   settingsFormat = pkgs.formats.yaml { };
 
diff --git a/nixos/modules/services/networking/quicktun.nix b/nixos/modules/services/networking/quicktun.nix
index c5f833ef7e29..f063bca2729d 100644
--- a/nixos/modules/services/networking/quicktun.nix
+++ b/nixos/modules/services/networking/quicktun.nix
@@ -8,8 +8,6 @@
 
 let
   inherit (lib) mkOption types mkIf;
-
-  opt = options.services.quicktun;
   cfg = config.services.quicktun;
 in
 {
diff --git a/nixos/modules/services/networking/scion/scion-ip-gateway.nix b/nixos/modules/services/networking/scion/scion-ip-gateway.nix
index 1801828c8ad0..3d83b522eee4 100644
--- a/nixos/modules/services/networking/scion/scion-ip-gateway.nix
+++ b/nixos/modules/services/networking/scion/scion-ip-gateway.nix
@@ -12,7 +12,6 @@ let
   cfg = config.services.scion.scion-ip-gateway;
   toml = pkgs.formats.toml { };
   json = pkgs.formats.json { };
-  connectionDir = if globalCfg.stateless then "/run" else "/var/lib";
   defaultConfig = {
     tunnel = { };
     gateway = {
diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index c91454f1e605..7afcba232989 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -9,7 +9,6 @@ let
   inherit (lib) types;
   inherit (lib.attrsets)
     filterAttrs
-    mapAttrs
     mapAttrs'
     mapAttrsToList
     nameValuePair
diff --git a/nixos/modules/services/search/typesense.nix b/nixos/modules/services/search/typesense.nix
index 8556bacd0a7a..bd53f6a9fb3f 100644
--- a/nixos/modules/services/search/typesense.nix
+++ b/nixos/modules/services/search/typesense.nix
@@ -12,7 +12,6 @@ let
     mkIf
     mkOption
     mkPackageOption
-    optionalString
     types
     ;
 
diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
index 5dfc3bed844f..f65163978299 100644
--- a/nixos/modules/services/system/kerberos/default.nix
+++ b/nixos/modules/services/system/kerberos/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption;
   inherit (lib.types) listOf str;
   cfg = config.services.kerberos_server;
   inherit (config.security.krb5) package;
diff --git a/nixos/modules/services/torrent/bitmagnet.nix b/nixos/modules/services/torrent/bitmagnet.nix
index 13369dab1f79..2d8ce218d427 100644
--- a/nixos/modules/services/torrent/bitmagnet.nix
+++ b/nixos/modules/services/torrent/bitmagnet.nix
@@ -15,7 +15,6 @@ let
     ;
   inherit (lib.types)
     bool
-    int
     port
     str
     submodule
diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
index 7374cad4f260..7b1ca5b4ff08 100644
--- a/nixos/modules/services/torrent/torrentstream.nix
+++ b/nixos/modules/services/torrent/torrentstream.nix
@@ -7,7 +7,6 @@
 
 let
   cfg = config.services.torrentstream;
-  dataDir = "/var/lib/torrentstream/";
 in
 {
   options.services.torrentstream = {
diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 5f90943fdc2b..3e1afd6ad1f7 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -16,7 +16,6 @@ let
     ;
 
   cfg = config.services.go2rtc;
-  opt = options.services.go2rtc;
 
   format = pkgs.formats.yaml { };
   configFile = format.generate "go2rtc.yaml" cfg.settings;
diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index f51b0c9a0dba..5e9bbbd1d8c4 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -8,7 +8,6 @@
 let
   inherit (lib)
     getExe
-    mkDefault
     mkEnableOption
     mkIf
     mkOption
diff --git a/nixos/modules/services/web-apps/cook-cli.nix b/nixos/modules/services/web-apps/cook-cli.nix
index e1addb21318e..e775037fbaf3 100644
--- a/nixos/modules/services/web-apps/cook-cli.nix
+++ b/nixos/modules/services/web-apps/cook-cli.nix
@@ -9,11 +9,7 @@ let
   cfg = config.services.cook-cli;
   inherit (lib)
     mkIf
-    mkEnableOption
-    mkPackageOption
-    mkOption
     getExe
-    types
     ;
 in
 {
diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 00daaaa74c94..7df3a71cd4e9 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -8,7 +8,7 @@
 with lib;
 
 let
-  inherit (lib.options) showOption showFiles;
+  inherit (lib.options) showFiles;
 
   cfg = config.services.dokuwiki;
   eachSite = cfg.sites;
diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
index 3b307327a6d7..b071e465145a 100644
--- a/nixos/modules/services/web-apps/drupal.nix
+++ b/nixos/modules/services/web-apps/drupal.nix
@@ -33,7 +33,6 @@ let
   inherit (pkgs)
     mariadb
     stdenv
-    writeShellScript
     ;
   cfg = config.services.drupal;
   eachSite = cfg.sites;
diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 6dc6c26bc089..ec54b98cdf0e 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -20,7 +20,6 @@ let
     concatMapStringsSep
     getExe
     mkMerge
-    mkDefault
     ;
 in
 {
diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index 5bda9afcf88d..83d9bbdc04e9 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -12,7 +12,6 @@ let
     mkIf
     mkOption
     types
-    literalExpression
     ;
 
   cfg = config.services.meme-bingo-web;
diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index bad9c0d95337..2fd1332d5f9b 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -13,7 +13,6 @@ let
     types
     literalExpression
     mkIf
-    mkDefault
     ;
   cfg = config.services.miniflux;
 
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 037792be9c82..4967587aa5b4 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -17,9 +17,7 @@ let
     types
     ;
   inherit (lib)
-    concatStringsSep
     literalExpression
-    mapAttrsToList
     optional
     optionalString
     ;
diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 8ba9c66c6750..2b6c6dc9507e 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -878,18 +878,9 @@ in
             ${package}/bin/movim-composer movim:migrate && echo $MOVIM_VERSION > ${cfg.dataDir}/.migration-version
           fi
         ''
-        + lib.optionalString (podConfigFlags != "") (
-          let
-            flags = lib.concatStringsSep " " (
-              [ "--no-interaction" ]
-              ++ lib.optional cfg.debug "-vvv"
-              ++ lib.optional (!cfg.debug && cfg.verbose) "-v"
-            );
-          in
-          ''
-            ${lib.getExe package} config ${podConfigFlags}
-          ''
-        );
+        + lib.optionalString (podConfigFlags != "") ''
+          ${lib.getExe package} config ${podConfigFlags}
+        '';
       };
 
       services.${phpExecutionUnit} = {
diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
index f136ef8b75f5..98976d81b960 100644
--- a/nixos/modules/services/web-apps/open-web-calendar.nix
+++ b/nixos/modules/services/web-apps/open-web-calendar.nix
@@ -13,8 +13,6 @@ let
     mkPackageOption
     mkDefault
     types
-    concatMapStringsSep
-    generators
     ;
   cfg = config.services.open-web-calendar;
 
diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 5045da9a89d5..184787d94c0e 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -7,7 +7,6 @@
 
 let
   inherit (lib)
-    literalExpression
     mkEnableOption
     mkIf
     mkOption
diff --git a/nixos/modules/services/web-apps/porn-vault/default.nix b/nixos/modules/services/web-apps/porn-vault/default.nix
index e493e5de7b84..a676daeb4904 100644
--- a/nixos/modules/services/web-apps/porn-vault/default.nix
+++ b/nixos/modules/services/web-apps/porn-vault/default.nix
@@ -11,12 +11,8 @@ let
   defaultConfig = import ./default-config.nix;
   inherit (lib)
     mkIf
-    mkEnableOption
-    mkPackageOption
     mkOption
     getExe
-    literalExpression
-    types
     ;
 in
 {
diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
index 47aaf5317b2d..21c5b9ec5b5a 100644
--- a/nixos/modules/services/web-apps/rimgo.nix
+++ b/nixos/modules/services/web-apps/rimgo.nix
@@ -10,7 +10,6 @@ let
     mkOption
     mkEnableOption
     mkPackageOption
-    mkDefault
     mkIf
     types
     literalExpression
diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index d7c8926536c2..e6222a0b581c 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -15,7 +15,6 @@ let
     types
     ;
   format = pkgs.formats.yaml { };
-  python = pkgs.python3;
 in
 
 {
diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index b2969ed1bcfa..3a0f66185ea1 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -15,7 +15,6 @@ let
     ;
   inherit (lib)
     optional
-    optionals
     optionalAttrs
     optionalString
     ;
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
diff --git a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
index 09ddc3fffc56..ffa5dede1194 100644
--- a/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
+++ b/nixos/modules/services/web-servers/nginx/tailscale-auth.nix
@@ -3,7 +3,6 @@
 let
   inherit (lib)
     genAttrs
-    maintainers
     mkAliasOptionModule
     mkEnableOption
     mkIf
diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index 57a91fe09159..7cf6dfaebaf9 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -1,7 +1,7 @@
 { config, lib, ... }:
 
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption;
   cfg = config.services.xserver.windowManager;
 in
 
diff --git a/nixos/modules/system/activation/lib-test.nix b/nixos/modules/system/activation/lib-test.nix
index 72039a6921a0..bb2628156774 100644
--- a/nixos/modules/system/activation/lib-test.nix
+++ b/nixos/modules/system/activation/lib-test.nix
@@ -6,7 +6,6 @@
   testers,
 }:
 let
-  inherit (lib) fileset;
 
   runTests = stdenv.mkDerivation {
     name = "tests-activation-lib";
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index d9a9631fba92..82f52fba51e7 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -12,10 +12,7 @@ with lib;
 let
   cfg = config.systemd.user;
 
-  systemd = config.systemd.package;
-
   inherit (systemdUtils.lib)
-    makeUnit
     generateUnits
     targetToUnit
     serviceToUnit
diff --git a/nixos/tests/calibre-web.nix b/nixos/tests/calibre-web.nix
index cf66ed1f1921..2e634bbba156 100644
--- a/nixos/tests/calibre-web.nix
+++ b/nixos/tests/calibre-web.nix
@@ -2,7 +2,6 @@
 
 let
   port = 3142;
-  defaultPort = 8083;
 in
 {
   name = "calibre-web";
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index ab6e5730fe4b..28d29f1a2f3e 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -14,7 +14,6 @@ let
       password = "password";
     }
   ];
-  jmxRolesFile = ./cassandra-jmx-roles;
   jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
   jmxPort = 7200; # Non-standard port so it doesn't accidentally work
   jmxPortStr = toString jmxPort;
diff --git a/nixos/tests/chromadb.nix b/nixos/tests/chromadb.nix
index de8454d5d131..69def43c801a 100644
--- a/nixos/tests/chromadb.nix
+++ b/nixos/tests/chromadb.nix
@@ -1,9 +1,5 @@
 { lib, pkgs, ... }:
 
-let
-  lib = pkgs.lib;
-
-in
 {
   name = "chromadb";
   meta.maintainers = [ ];
diff --git a/nixos/tests/common/auto.nix b/nixos/tests/common/auto.nix
index 1be1851a7f4b..07138bde4e21 100644
--- a/nixos/tests/common/auto.nix
+++ b/nixos/tests/common/auto.nix
@@ -1,7 +1,6 @@
 { config, lib, ... }:
 
 let
-  dmcfg = config.services.xserver.displayManager;
   cfg = config.test-support.displayManager.auto;
 in
 {
diff --git a/nixos/tests/dublin-traceroute.nix b/nixos/tests/dublin-traceroute.nix
index 51532ede15eb..8645001a0fbd 100644
--- a/nixos/tests/dublin-traceroute.nix
+++ b/nixos/tests/dublin-traceroute.nix
@@ -4,19 +4,6 @@
 # router connected to both that performs Network Address Translation
 # for the client.
 { pkgs, lib, ... }:
-let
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
-in
 {
   name = "dublin-traceroute";
   meta = with pkgs.lib.maintainers; {
diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index d2ccfe1d7ab3..700f0a0d58df 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -14,7 +14,6 @@
 let
   inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
   initialRootPassword = "notproduction";
-  rootProjectId = "2";
 
   aliceUsername = "alice";
   aliceUserId = "2";
@@ -23,7 +22,6 @@ let
   aliceProjectName = "test-alice";
 
   bobUsername = "bob";
-  bobUserId = "3";
   bobPassword = "XwkkBbl2SiIwabQzgcoaTbhsotijEEtF";
   bobProjectId = "2";
 in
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
diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
index 27887bdb339c..eb024be44fa9 100644
--- a/nixos/tests/grafana/basic.nix
+++ b/nixos/tests/grafana/basic.nix
@@ -2,7 +2,7 @@ import ../make-test-python.nix (
   { lib, pkgs, ... }:
 
   let
-    inherit (lib) mkMerge nameValuePair maintainers;
+    inherit (lib) mkMerge;
 
     baseGrafanaConf = {
       services.grafana = {
diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
index 550b2c4189e0..8fed76d5b282 100644
--- a/nixos/tests/grafana/provision/default.nix
+++ b/nixos/tests/grafana/provision/default.nix
@@ -2,7 +2,7 @@ import ../../make-test-python.nix (
   { lib, pkgs, ... }:
 
   let
-    inherit (lib) mkMerge maintainers;
+    inherit (lib) mkMerge;
 
     baseGrafanaConf = {
       services.grafana = {
diff --git a/nixos/tests/intune.nix b/nixos/tests/intune.nix
index 3a271353a22c..2e7518149353 100644
--- a/nixos/tests/intune.nix
+++ b/nixos/tests/intune.nix
@@ -25,9 +25,6 @@
     };
   nodes.pam =
     { nodes, ... }:
-    let
-      user = nodes.machine.users.users.alice;
-    in
     {
       services.intune.enable = true;
       imports = [ ./common/user-account.nix ];
diff --git a/nixos/tests/libuiohook.nix b/nixos/tests/libuiohook.nix
index 34a200bd0349..98d8876022e7 100644
--- a/nixos/tests/libuiohook.nix
+++ b/nixos/tests/libuiohook.nix
@@ -23,9 +23,6 @@
 
   testScript =
     { nodes, ... }:
-    let
-      user = nodes.client.config.users.users.alice;
-    in
     ''
       client.wait_for_x()
       client.succeed("su - alice -c ${pkgs.libuiohook.test}/share/uiohook_tests >&2 &")
diff --git a/nixos/tests/lomiri-camera-app.nix b/nixos/tests/lomiri-camera-app.nix
index 80b50fb62742..d678dfe1e05c 100644
--- a/nixos/tests/lomiri-camera-app.nix
+++ b/nixos/tests/lomiri-camera-app.nix
@@ -59,45 +59,40 @@ in
 
       enableOCR = true;
 
-      testScript =
-        let
-          qrLabel = "Feed";
-          qrContent = "Test";
-        in
-        ''
-          machine.wait_for_x()
-
-          with subtest("lomiri camera launches"):
-              machine.succeed("lomiri-camera-app >&2 &")
-              # emitted twice
-              machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
-              machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
-              machine.sleep(10)
-              machine.send_key("alt-f10")
-              machine.sleep(5)
-              machine.wait_for_text("Cannot access")
-              machine.screenshot("lomiri-camera_open")
-
-          machine.succeed("pgrep -afx lomiri-camera-app >&2")
-          machine.succeed("pkill -efx lomiri-camera-app >&2")
-          machine.wait_until_fails("pgrep -afx lomiri-camera-app >&2")
-
-          # Sometimes, GStreamer errors out on camera init with: CameraBin error: "Failed to allocate required memory."
-          # Adding more VM memory didn't affect this. Maybe flaky in general?
-          # Current assumption: Camera access gets requested in a weird/still-in-use state, so sleep abit
-          machine.sleep(10)
-
-          with subtest("lomiri camera localisation works"):
-              machine.succeed("env LANG=de_DE.UTF-8 lomiri-camera-app >&2 &")
-              # emitted twice
-              machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
-              machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
-              machine.sleep(10)
-              machine.send_key("alt-f10")
-              machine.sleep(5)
-              machine.wait_for_text("Zugriff auf")
-              machine.screenshot("lomiri-camera_localised")
-        '';
+      testScript = ''
+        machine.wait_for_x()
+
+        with subtest("lomiri camera launches"):
+            machine.succeed("lomiri-camera-app >&2 &")
+            # emitted twice
+            machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
+            machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text("Cannot access")
+            machine.screenshot("lomiri-camera_open")
+
+        machine.succeed("pgrep -afx lomiri-camera-app >&2")
+        machine.succeed("pkill -efx lomiri-camera-app >&2")
+        machine.wait_until_fails("pgrep -afx lomiri-camera-app >&2")
+
+        # Sometimes, GStreamer errors out on camera init with: CameraBin error: "Failed to allocate required memory."
+        # Adding more VM memory didn't affect this. Maybe flaky in general?
+        # Current assumption: Camera access gets requested in a weird/still-in-use state, so sleep abit
+        machine.sleep(10)
+
+        with subtest("lomiri camera localisation works"):
+            machine.succeed("env LANG=de_DE.UTF-8 lomiri-camera-app >&2 &")
+            # emitted twice
+            machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
+            machine.wait_for_console_text("updateViewfinderResolution: viewfinder resolutions is not known yet")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text("Zugriff auf")
+            machine.screenshot("lomiri-camera_localised")
+      '';
     }
   );
 
diff --git a/nixos/tests/matrix/dendrite.nix b/nixos/tests/matrix/dendrite.nix
index 0540cb3b7f3c..4686a11692af 100644
--- a/nixos/tests/matrix/dendrite.nix
+++ b/nixos/tests/matrix/dendrite.nix
@@ -1,6 +1,5 @@
 { pkgs, ... }:
 let
-  homeserverUrl = "http://homeserver:8008";
 
   private_key = pkgs.runCommand "matrix_key.pem" {
     buildInputs = [ pkgs.dendrite ];
diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
index 5aeffaa97b42..cc780d4ed442 100644
--- a/nixos/tests/matter-server.nix
+++ b/nixos/tests/matter-server.nix
@@ -1,9 +1,5 @@
 { pkgs, lib, ... }:
 
-let
-  chipVersion = pkgs.python311Packages.home-assistant-chip-core.version;
-in
-
 {
   name = "matter-server";
   meta.maintainers = with lib.maintainers; [ leonm1 ];
diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index bf3a74e6330d..941e46804475 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -37,9 +37,6 @@ let
     minioClient.put_object('test-bucket', 'test.txt', sio, sio_len, content_type='text/plain')
   '';
   rootCredentialsFile = "/etc/nixos/minio-root-credentials";
-  credsPartial = pkgs.writeText "minio-credentials-partial" ''
-    MINIO_ROOT_USER=${accessKey}
-  '';
   credsFull = pkgs.writeText "minio-credentials-full" ''
     MINIO_ROOT_USER=${accessKey}
     MINIO_ROOT_PASSWORD=${secretKey}
diff --git a/nixos/tests/nats.nix b/nixos/tests/nats.nix
index ea9dcf34e4d8..1ade6db432fc 100644
--- a/nixos/tests/nats.nix
+++ b/nixos/tests/nats.nix
@@ -46,33 +46,29 @@ in
       client2 = client;
     };
 
-  testScript =
-    let
-      file = "/tmp/msg";
-    in
-    ''
-      def nats_cmd(*args):
-          return (
-              "nats "
-              "--server=nats://server:${toString port} "
-              "--user=${username} "
-              "--password=${password} "
-              "{}"
-          ).format(" ".join(args))
+  testScript = ''
+    def nats_cmd(*args):
+        return (
+            "nats "
+            "--server=nats://server:${toString port} "
+            "--user=${username} "
+            "--password=${password} "
+            "{}"
+        ).format(" ".join(args))
 
-      def parallel(*fns):
-          from threading import Thread
-          threads = [ Thread(target=fn) for fn in fns ]
-          for t in threads: t.start()
-          for t in threads: t.join()
+    def parallel(*fns):
+        from threading import Thread
+        threads = [ Thread(target=fn) for fn in fns ]
+        for t in threads: t.start()
+        for t in threads: t.join()
 
-      start_all()
-      server.wait_for_unit("nats.service")
+    start_all()
+    server.wait_for_unit("nats.service")
 
-      with subtest("pub sub"):
-          parallel(
-              lambda: client1.succeed(nats_cmd("sub", "--count", "1", "${topic}")),
-              lambda: client2.succeed("sleep 2 && {}".format(nats_cmd("pub", "${topic}", "hello"))),
-          )
-    '';
+    with subtest("pub sub"):
+        parallel(
+            lambda: client1.succeed(nats_cmd("sub", "--count", "1", "${topic}")),
+            lambda: client2.succeed("sleep 2 && {}".format(nats_cmd("pub", "${topic}", "hello"))),
+        )
+  '';
 }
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
index f7c15f3fe1ff..3166c173fc59 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -13,7 +13,6 @@ let
       ./ssh-keys.nix;
 
   inherit (import ssh-keys pkgs)
-    snakeOilPrivateKey
     snakeOilPublicKey
     ;
 in
diff --git a/nixos/tests/pam/pam-file-contents.nix b/nixos/tests/pam/pam-file-contents.nix
index c0342ebaaf7b..3f027a9ff2b3 100644
--- a/nixos/tests/pam/pam-file-contents.nix
+++ b/nixos/tests/pam/pam-file-contents.nix
@@ -1,6 +1,3 @@
-let
-  name = "pam";
-in
 { pkgs, ... }:
 {
   name = "pam-file-contents";
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..081351e026bd 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -1,7 +1,6 @@
 { lib, pkgs, ... }:
 let
   inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-  backupPath = "/home/backup";
 in
 {
   name = "pgbackrest-sftp";
diff --git a/nixos/tests/sftpgo.nix b/nixos/tests/sftpgo.nix
index d8c02a3bc9cc..33fcb6abdf64 100644
--- a/nixos/tests/sftpgo.nix
+++ b/nixos/tests/sftpgo.nix
@@ -128,11 +128,8 @@ let
 
   adminUsername = "admin";
   adminPassword = "secretadminpassword";
-  aliceUsername = "alice";
   alicePassword = "secretalicepassword";
-  bobUsername = "bob";
   bobPassword = "secretbobpassword";
-  eveUsername = "eve";
   evePassword = "secretevepassword";
   sharedFolderName = "shared";
 
diff --git a/nixos/tests/signal-desktop.nix b/nixos/tests/signal-desktop.nix
index 398f8603308c..180b0548d351 100644
--- a/nixos/tests/signal-desktop.nix
+++ b/nixos/tests/signal-desktop.nix
@@ -41,9 +41,6 @@ in
 
   testScript =
     { nodes, ... }:
-    let
-      user = nodes.machine.config.users.users.alice;
-    in
     ''
       start_all()
       machine.wait_for_x()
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
diff --git a/nixos/tests/vscode-remote-ssh.nix b/nixos/tests/vscode-remote-ssh.nix
index 852011735e27..2e99430c49a6 100644
--- a/nixos/tests/vscode-remote-ssh.nix
+++ b/nixos/tests/vscode-remote-ssh.nix
@@ -1,5 +1,5 @@
 import ./make-test-python.nix (
-  { lib, pkgs, ... }@args:
+  { lib, pkgs, ... }:
   let
     inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
 
diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix
index 7f627e14404c..e77b91039a89 100644
--- a/nixos/tests/web-apps/immich-public-proxy.nix
+++ b/nixos/tests/web-apps/immich-public-proxy.nix
@@ -3,7 +3,7 @@
   name = "immich-public-proxy";
 
   nodes.machine =
-    { pkgs, ... }@args:
+    { pkgs, ... }:
     {
       virtualisation.memorySize = 2048; # test hits OOM with default 1024
       environment.systemPackages = [
diff --git a/nixos/tests/windmill/default.nix b/nixos/tests/windmill/default.nix
index 5f4ffa66467f..3d432f19dd4b 100644
--- a/nixos/tests/windmill/default.nix
+++ b/nixos/tests/windmill/default.nix
@@ -1,4 +1,4 @@
-{ runTest, ... }@testArgs:
+{ runTest, ... }:
 {
   apiIntegration = runTest ./api-integration.nix;
 }
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 32ec73d13008..09caddc72905 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -82,7 +82,6 @@
 }:
 
 let
-  filename = "android-studio-${version}-linux.tar.gz";
 
   androidStudio = stdenv.mkDerivation {
     pname = "${pname}-unwrapped";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
index 62ae7497df0c..2759d82fc5e0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
@@ -29,10 +29,6 @@
 self:
 let
 
-  inherit (import ./lib-override-helper.nix pkgs lib)
-    markBroken
-    ;
-
   # Use custom elpa url fetcher with fallback/uncompress
   fetchurl = buildPackages.callPackage ./fetchelpa.nix { };
 
diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 16a5bbebef24..ebbdfe8975ef 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -28,7 +28,6 @@
 
 let
   pname = "sublimetext3";
-  packageAttribute = "sublime3${lib.optionalString dev "-dev"}";
   binaries = [
     "sublime_text"
     "plugin_host"
@@ -41,8 +40,6 @@ let
     "sublime3"
   ];
   downloadUrl = "https://download.sublimetext.com/sublime_text_3_build_${buildVersion}_${arch}.tar.bz2";
-  versionUrl = "https://download.sublimetext.com/latest/${if dev then "dev" else "stable"}";
-  versionFile = toString ./packages.nix;
   archSha256 = if stdenv.hostPlatform.system == "i686-linux" then x32sha256 else x64sha256;
   arch = if stdenv.hostPlatform.system == "i686-linux" then "x32" else "x64";
 
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 37f886e25e6d..ccb844f714a5 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -13,12 +13,10 @@ let
     stdenv
     fetchurl
     fetchpatch
-    fetchpatch2
     pkg-config
     intltool
     glib
     fetchFromGitHub
-    fetchFromGitLab
     ;
 
   # We cannot use gimp from the arguments directly, or it would be shadowed by the one
diff --git a/pkgs/applications/misc/sweethome3d/editors.nix b/pkgs/applications/misc/sweethome3d/editors.nix
index 8a9959832da7..cb9bd6dbe154 100644
--- a/pkgs/applications/misc/sweethome3d/editors.nix
+++ b/pkgs/applications/misc/sweethome3d/editors.nix
@@ -100,8 +100,6 @@ let
 
     };
 
-  d2u = lib.replaceStrings [ "." ] [ "_" ];
-
 in
 {
 
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index f879a7e052f7..2250813c7198 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -116,18 +116,6 @@ let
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
diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 39d066451db5..de99449ac848 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -19,7 +19,7 @@ let
       jdk,
       updateScript ? null,
       ...
-    }@attrs:
+    }:
     let
       desktopItem = makeDesktopItem {
         categories = [
diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index ab44afb750d5..df437ddb999c 100644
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
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index a6c8982791f2..4bf37d3e23ca 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -24,7 +24,6 @@ let
     ;
 
   inherit (lib.strings)
-    concatMapStrings
     concatMapStringsSep
     optionalString
     ;
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2ca83c4fe503..5a51a833f1ac 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -31,7 +31,7 @@ rec {
   };
 
   extract =
-    args@{
+    {
       pname,
       version,
       name ? null,
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index b97eb905bd31..faac802f775f 100644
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
diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
index 13e1ddd2537c..e223af44cbc9 100644
--- a/pkgs/build-support/build-typst-package.nix
+++ b/pkgs/build-support/build-typst-package.nix
@@ -36,7 +36,7 @@ lib.extendMkDerivation {
     {
       typstDeps ? [ ],
       ...
-    }@attrs:
+    }:
     {
       name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
 
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 10175e91a070..3117774a5948 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -106,7 +106,7 @@ let
     versionAtLeast
     ;
 
-  inherit (stdenvNoCC) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenvNoCC) hostPlatform targetPlatform;
 
   includeFortifyHeaders' =
     if includeFortifyHeaders != null then
@@ -129,9 +129,6 @@ let
   cc_solib =
     optionalString (!nativeTools) (getLib cc)
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
-  cc_bin =
-    optionalString (!nativeTools) (getBin cc)
-    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
   coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 074e37b61d8c..75ee06f709a0 100644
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
diff --git a/pkgs/build-support/fetchtorrent/default.nix b/pkgs/build-support/fetchtorrent/default.nix
index 5eb6aa5f7241..ed55ac54d21f 100644
--- a/pkgs/build-support/fetchtorrent/default.nix
+++ b/pkgs/build-support/fetchtorrent/default.nix
@@ -57,31 +57,6 @@ let
   #
   # This warning was introduced for 25.11, so we can remove handling of the
   # `flatten` argument once that release is no longer supported.
-  warnings =
-    if backend == "rqbit" && flatten == null then
-      [
-        ''
-          `fetchtorrent` with the rqbit backend may or may not have the
-          downloaded files stored in a subdirectory of the output directory.
-          Verify which behaviour you need, and set the `flatten` argument to
-          `fetchtorrent` accordingly.
-
-          The `flatten = false` behaviour will still produce a warning, as this
-          behaviour is deprecated.  It is only available with the "rqbit" backend
-          to provide temporary support for users who are relying on the
-          previous incorrect behaviour.  For a warning-free evaluation, use
-          `flatten = true`.
-        ''
-      ]
-    else if flatten == false then
-      [
-        ''
-          `fetchtorrent` with `flatten = false` is deprecated and will be
-          removed in a future release.
-        ''
-      ]
-    else
-      [ ];
 in
 assert lib.assertMsg (config != { } -> backend == "transmission") ''
   json config for configuring fetchtorrent only works with the transmission backend
diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
index 69d47d589998..d68fd4d259cd 100644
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
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4376fef41085..9ae8a81e7276 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -49,7 +49,7 @@ lib.extendMkDerivation {
 
       # the rest are given to fetchurl as is
       ...
-    }@args:
+    }:
 
     let
       tmpFilename =
diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index fa9bbc1ca8c4..b915c57b2b32 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -24,15 +24,11 @@ let
     removePrefix
     replaceStrings
     stringLength
-    sub
     substring
     toList
-    trace
     ;
 
   inherit (lib.strings) match split typeOf;
-
-  debug = a: trace a a;
   last = l: elemAt l ((length l) - 1);
 in
 rec {
diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..14035bc541e2 100644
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
index 2d0b29bf76d6..460818f3c32f 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation {
     let
       addFlags = optionalString stdenv.targetPlatform.isStatic "--static";
       shell = getBin stdenvNoCC.shell + stdenvNoCC.shell.shellPath or "";
-      prog = "${getBin pkg-config}/bin/${baseBinName}";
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
index 1155338c2fb1..3830d4d83dd5 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
@@ -5,20 +5,6 @@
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
   updateFeatures =
     f: up: functions:
     builtins.deepSeq f (
diff --git a/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix b/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
index 857862b54100..823c5474f3be 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/rcgen-crates.nix
@@ -4816,7 +4816,7 @@ rec {
         # Adds devDependencies to the crate with rootPackageId.
         runTests ? false,
         ...
-      }@args:
+      }:
       assert (builtins.isAttrs crateConfigs);
       assert (builtins.isString packageId);
       assert (builtins.isString rootPackageId);
diff --git a/pkgs/build-support/vm/test.nix b/pkgs/build-support/vm/test.nix
index 3a7adcbd216e..006803052f32 100644
--- a/pkgs/build-support/vm/test.nix
+++ b/pkgs/build-support/vm/test.nix
@@ -7,7 +7,6 @@
 }:
 let
   inherit (vmTools)
-    buildRPM
     diskImages
     makeImageTestScript
     runInLinuxImage
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index e39681865ab2..a9b0b8767e87 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -18,7 +18,6 @@ let
   inherit (lib) getExe recurseIntoAttrs;
 
   inherit (writers)
-    makeFSharpWriter
     writeBash
     writeBashBin
     writeBabashka
diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index 43d8756ad455..88a7d046fbfc 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -25,650 +25,6 @@ let
     hash = "sha256-ePhAUBebeZP5exfBOGpUTTntAeZIdsolPuyhpbv0GVo=";
   };
 
-  aeronAll_1_48_6 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.6";
-    hash = "sha256-IWURDka8Qudit1nN/aHi4DHOAxpj++/1iSAbI5QNaBg=";
-  };
-
-  aeronSamples_1_48_6 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.6";
-    artifactId = "aeron-samples";
-    hash = "sha256-L5DFzZSfBRSGZOxDkfX1CTYyRNawd8tJLQaLZzYQTew=";
-  };
-
-  aeronAll_1_48_5 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.5";
-    hash = "sha256-yPLTh8bYBRwG0y5Tc+Z9TSSoYZSe55RQOb22LbBL804=";
-  };
-
-  aeronSamples_1_48_5 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.5";
-    artifactId = "aeron-samples";
-    hash = "sha256-poxiGXdA2SWJQ1oFe8kh2q5T5GOytrxcAhkNv5k64Qo=";
-  };
-
-  aeronAll_1_48_4 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.4";
-    hash = "sha256-6a8rgdNPkbYqo8N/7tSS4LxDF1j0s4JvDlYNSUSgrog=";
-  };
-
-  aeronSamples_1_48_4 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.4";
-    artifactId = "aeron-samples";
-    hash = "sha256-nB5YqF+jd2C8f++1pH36aZNtuscfP5ZMKx/6W3iiz4I=";
-  };
-
-  aeronAll_1_48_3 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.3";
-    hash = "sha256-VEyowi5J7mJWQ+Xj8dO7iL2cHLkeEzcJZkk5yyuDeuU=";
-  };
-
-  aeronSamples_1_48_3 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.3";
-    artifactId = "aeron-samples";
-    hash = "sha256-/E7fF8Np8D3/DYHYLeRjLPkP3AQJ5kTYvZRsQmyUBzk=";
-  };
-
-  aeronAll_1_48_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.2";
-    hash = "sha256-PQFlitiG43NO8zx/JfXiu7R5x/cYU/o5/x9U4/CioEw=";
-  };
-
-  aeronSamples_1_48_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-nQ4kv/nQV0zkDgCL716AtRzEK/FDenHZMFNOhgVkd3s=";
-  };
-
-  aeronAll_1_48_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.1";
-    hash = "sha256-ZRf4YZLxF1O6GhWpCFS/PJqIHyti3dHCXPoxuuiJEz0=";
-  };
-
-  aeronSamples_1_48_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-wtCOtwtp6hQUm7SfCV5yP4bwxufs8kRgA4V9/LRoAls=";
-  };
-
-  aeronAll_1_48_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.48.0";
-    hash = "sha256-eUc9tdR6iOGivovzX00VxLuHvEcXMFKxs2oJqug+ayA=";
-  };
-
-  aeronSamples_1_48_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.48.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-31WO354XNsR2sZNPoh9kCNfSTz/ZM44IoRnmsx1iwMU=";
-  };
-
-  aeronAll_1_47_7 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.7";
-    hash = "sha256-8j2nKjAjZ3tpGbCPtQ3opGL4y3vVR2kC5Wh8xQvVG8Q=";
-  };
-
-  aeronSamples_1_47_7 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.7";
-    artifactId = "aeron-samples";
-    hash = "sha256-zKan26LpNFOAst78qN0S9tmG59oKKowVphCYKfMu1lg=";
-  };
-
-  aeronAll_1_47_5 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.5";
-    hash = "sha256-Hi7I/N+L4l05rNjfqPf4fUEFOAzt8FWx5T9UDAdVOLI=";
-  };
-
-  aeronSamples_1_47_5 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.5";
-    artifactId = "aeron-samples";
-    hash = "sha256-VFFfZKosTfMx1/C8qgSZNpYGP9oqN2y+rcbyTNH7vYE=";
-  };
-
-  aeronAll_1_47_4 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.4";
-    hash = "sha256-PHc3vcRYI1rIJanrNyz7wCFE9znzPZMprPGO+oO8Tgc=";
-  };
-
-  aeronSamples_1_47_4 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.4";
-    artifactId = "aeron-samples";
-    hash = "sha256-z/FubK2sIDm8KtlaNwrO1nTlZrw+PC9tjGoiWbe7wBE=";
-  };
-
-  aeronAll_1_47_3 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.3";
-    hash = "sha256-K5pVvHY0jltueoEjTv8tr9z/EtTwkhLjgE9Qw+mtN50=";
-  };
-
-  aeronSamples_1_47_3 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.3";
-    artifactId = "aeron-samples";
-    hash = "sha256-6HU7ykfDXlrQCdB5hYjZsQV+s0yFybXKqN8QHkEqSrw=";
-  };
-
-  aeronAll_1_47_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.2";
-    hash = "sha256-qQAp3YcuIoxIJKgxoZ1ahNGRjS+b+Vr6PicN3S4xYUw=";
-  };
-
-  aeronSamples_1_47_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-GVmAxQQZrfixMqylDh/TNXJk4cF0Z1Tg/iTaeohRrdw=";
-  };
-
-  aeronAll_1_47_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.1";
-    hash = "sha256-QoKJxdkrZ8P7JwCFUGZ1lukG/Q4MgwksAp1R5RdVea0=";
-  };
-
-  aeronSamples_1_47_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-FPkDrp0vyStm62Kf+F160KTXhNu5CdaQaB48uJkNC78=";
-  };
-
-  aeronAll_1_47_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.47.0";
-    hash = "sha256-CfWsJBpk637o+CKkvpAMS+muEY/8tCh4SkEML8kYY1k=";
-  };
-
-  aeronSamples_1_47_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.47.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-QVlBif/EmzFTB3XPLWXRdZME46Ipky+O300AH+kd9+M=";
-  };
-
-  aeronAll_1_46_9 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.9";
-    hash = "sha256-HlIZfQHb3lKE773cE3bWZfAmkUkHD9qhUqHwlPLSvrw=";
-  };
-
-  aeronSamples_1_46_9 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.9";
-    artifactId = "aeron-samples";
-    hash = "sha256-o1PcXx8/z+rDHzTP/zSK2LjLM1TRmqSxW/KtCNBzsuc=";
-  };
-
-  aeronAll_1_46_8 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.8";
-    hash = "sha256-+Y6kz+rvnzw4Q/K00Y1us3XQAkHpUSoe1nAS9yS6U4I=";
-  };
-
-  aeronSamples_1_46_8 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.8";
-    artifactId = "aeron-samples";
-    hash = "sha256-7kT+Ueg9RxrjKmLSfuUMpqbhUkGwGq0P3fpw2J1ruyg=";
-  };
-
-  aeronAll_1_46_7 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.7";
-    hash = "sha256-3tLtPFtzmR4xxDmnViopTl1VZvlVw6noEImiimtbnVU=";
-  };
-
-  aeronSamples_1_46_7 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.7";
-    artifactId = "aeron-samples";
-    hash = "sha256-XaG8r2a2xXRUqdgK491KOSlptSu7dM3vzEHAh91aBqI=";
-  };
-
-  aeronAll_1_46_6 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.6";
-    hash = "sha256-PMcXyzpjBkBC4qnb76D+22qPdgs7mhagZDWvGt9CXwk=";
-  };
-
-  aeronSamples_1_46_6 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.6";
-    artifactId = "aeron-samples";
-    hash = "sha256-JBf5531tiRY8w1lSPfic2TnepNln6CJ3PC9S56Fi68Q=";
-  };
-
-  aeronAll_1_46_5 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.5";
-    hash = "sha256-ozFVbbNqqYb+giORCtTkNBcn06F0Lfu12Eyd5r/E370=";
-  };
-
-  aeronSamples_1_46_5 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.5";
-    artifactId = "aeron-samples";
-    hash = "sha256-0U/Ye9VcCeCtpBdBE7JUaEHe4wsE+yoa+ndLPVJiuBs=";
-  };
-
-  aeronAll_1_46_4 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.4";
-    hash = "sha256-9TMGUZ9NUYMXihSFElifeqpJc0Sz7ks9NOcvjUSofaM=";
-  };
-
-  aeronSamples_1_46_4 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.4";
-    artifactId = "aeron-samples";
-    hash = "sha256-qo+HRhsdK/LLpAcZz4M4gxlngnokYIaJc1F/KMX8sDQ=";
-  };
-
-  aeronAll_1_46_3 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.3";
-    hash = "sha256-lToJIeTM84rAA/oiNqRNdYs5Ropfuw9WJ08Nb0m87MQ=";
-  };
-
-  aeronSamples_1_46_3 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.3";
-    artifactId = "aeron-samples";
-    hash = "sha256-MRNGUCOW3w7gctNLsle39Zus89RBS1ukc34o4pzHOnU=";
-  };
-
-  aeronAll_1_46_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.2";
-    hash = "sha256-2iwmx1X1gbjUabRyCR6Ek6iuDKhtvgEonwBdbF0h3MY=";
-  };
-
-  aeronSamples_1_46_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-jv8tWpuuRnCQSlGGtd9ger562IF/5x0wSEtrlM1s1Ks=";
-  };
-
-  aeronAll_1_46_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.1";
-    hash = "sha256-KH2mt64ewpdwLOM7q95l0j3ftLOCu3uICcaVUXe/vyY=";
-  };
-
-  aeronSamples_1_46_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-IF9dRX/EUUF8An/baMxb9iEXq/wZlvvgdzKIk2c8+aA=";
-  };
-
-  aeronAll_1_46_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.46.0";
-    hash = "sha256-ngFeYSDJxxqxawtGrALZrsjRO9WlPdnhdO9NuZKhPr8=";
-  };
-
-  aeronSamples_1_46_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.46.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-arnWZD5znkrnn4usKG2R3gdUXljYKvoibFQ0b466iks=";
-  };
-
-  aeronAll_1_45_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.45.2";
-    hash = "sha256-m1FJwC+1ZZlCPTU9KksLq7ozP3X1v7/kZaCb/vFwveQ=";
-  };
-
-  aeronSamples_1_45_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.45.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-RB51I7WjV19pT7FCUH9FVrcbt64vjPIjMjRxgLIzEjw=";
-  };
-
-  aeronAll_1_45_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.45.1";
-    hash = "sha256-cD50jk95OAcdPKJuc45t1O6WVRgM2j1gMZ5IudbL4U8=";
-  };
-
-  aeronSamples_1_45_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.45.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-QSC5Yp35eJjUHByShdQWDP14jW1Y3pL3osLDGLsxsqg=";
-  };
-
-  aeronAll_1_45_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.45.0";
-    hash = "sha256-gImfORn61k1fVyqPfr5Uk2Hu5yPfnShCXIUB3qSuFnI=";
-  };
-
-  aeronSamples_1_45_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.45.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-7o37/YzQHTBguTlpoIXFa8JNFtyG7zKKnVdijIqAeDY=";
-  };
-
-  aeronAll_1_44_7 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.7";
-    hash = "sha256-ZbM17fXbCZQWYjE1QG6MO506sMqth9ukD1an3RbxypA=";
-  };
-
-  aeronSamples_1_44_7 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.7";
-    artifactId = "aeron-samples";
-    hash = "sha256-vBtx5bN4JtOhvQwoHAof1Y7uLPiadQCNscw5eiaYDec=";
-  };
-
-  aeronAll_1_44_6 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.6";
-    hash = "sha256-FJSPOvjXgcuqQQn8VuXz87sj4qfN7Ayt0CHg6CE2uHA=";
-  };
-
-  aeronSamples_1_44_6 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.6";
-    artifactId = "aeron-samples";
-    hash = "sha256-9NKudRW06/Q7xg/tDaVixBy1J0Pv3Y6FGOq0oG/IXO0=";
-  };
-
-  aeronAll_1_44_5 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.5";
-    hash = "sha256-s9Jo2sU4obp6OrfLZjJvRlXYpyg3gsVnYH5xNQSjQSQ=";
-  };
-
-  aeronSamples_1_44_5 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.5";
-    artifactId = "aeron-samples";
-    hash = "sha256-hvRBaMoEM2KTHDXLruRnrUMi7VQH8QdDr79y1pLk/PA=";
-  };
-
-  aeronAll_1_44_4 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.4";
-    hash = "sha256-CfoB7zJ4ZWZXOvy7fZoCg5zCiHI+6CTxLd7UgWslC5I=";
-  };
-
-  aeronSamples_1_44_4 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.4";
-    artifactId = "aeron-samples";
-    hash = "sha256-ZGkYlQCV60R1Ua3ecqBkCD3CN2r+/opx1oI1lKsqC7w=";
-  };
-
-  aeronAll_1_44_3 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.3";
-    hash = "sha256-uqjLQUE6IEvGMwZqUOocL0NfK+dPIaQAJTAILIK6Kao=";
-  };
-
-  aeronSamples_1_44_3 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.3";
-    artifactId = "aeron-samples";
-    hash = "sha256-EfkhMx4iQIDqk3jnVf1oEvb21sN9GyLwJJjok619YW0=";
-  };
-
-  aeronAll_1_44_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.2";
-    hash = "sha256-C3xr8OeVVpnmE70j+5meawWg+56/FhIBqQm9BTwbOj4=";
-  };
-
-  aeronSamples_1_44_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-laY1xdgaBwwCVdAUrJtrFW2rduguRdcpTaglcWa0jB0=";
-  };
-
-  aeronAll_1_44_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.1";
-    hash = "sha256-O80bWp7F6mRh3me1znzpfFfFEpvvMVjL4PrAt7+3Fq0=";
-  };
-
-  aeronSamples_1_44_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-ZSuTed45BRzr4JJuGeXghUgEifv/FpnCzTNJWa+nwjo=";
-  };
-
-  aeronAll_1_44_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.44.0";
-    hash = "sha256-j7WXJaIQZPKOTLmZg+nGxLUowYAuZYj062pmxS0ycnk=";
-  };
-
-  aeronSamples_1_44_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.44.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-DXsYKnFvQT2BRGZyLXIfLBxglZMFRKBG3VDXD0UITLU=";
-  };
-
-  aeronAll_1_43_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.43.0";
-    hash = "sha512-ZKjUA1Kp++RLnCNUOi2K/iGc4zIIR4pC4j8qPfO+rcgp7ghZfgsXO8sB+JD307kzeikUXnPFX7ef28DlzI8s8Q==";
-  };
-
-  aeronSamples_1_43_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.43.0";
-    artifactId = "aeron-samples";
-    hash = "sha512-a/ti4Kd8WwzOzDGMgdYk0pxsu8vRA4kRD9cm4D3S+r6xc/rL8ECHVoogOMDeabDd1EYSIbx/sKE01BJOW7BVsg==";
-  };
-
-  aeronAll_1_42_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.42.1";
-    hash = "sha512-pjX+JopK6onDwElMIroj+ZXrKwdPj5H2uPg08XgNlrK1rAkHo9MUT8weBGbuFVFDLeqOZrHj0bt1wJ9XgYY5aA==";
-  };
-
-  aeronSamples_1_42_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.42.1";
-    artifactId = "aeron-samples";
-    hash = "sha512-4JnHn22vJf2lmOg6ev5PD+/YiaL3KgfuyWAK92djX3KBVXO7ERMY2kH79dveVCJG1rbekvE1j1pnjaAIxwJcqg==";
-  };
-
-  aeronAll_1_42_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.42.0";
-    hash = "sha256-rcUKHUh2rsBvO8kn2x+wYFRuM9XV21hINwFG7ej6uyw=";
-  };
-
-  aeronSamples_1_42_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.42.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-dmLEuEcgUuoEBEM0zW+c+0o6oOpIk+5FCzZgP5j1jXk=";
-  };
-
-  aeronAll_1_41_6 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.6";
-    hash = "sha256-YUfQ98lGEeGjl1LB12tP9fON+KycMUJFI7ntqsYa3O8=";
-  };
-
-  aeronSamples_1_41_6 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.6";
-    artifactId = "aeron-samples";
-    hash = "sha256-vaO2meykLq5aK6Y0DINcVCq920Qns8GCFu18CavCvis=";
-  };
-
-  aeronAll_1_41_5 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.5";
-    hash = "sha256-+yYOBwRsWgAtmDplB9dltU76wTX650KharSkMjWlG6M=";
-  };
-
-  aeronSamples_1_41_5 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.5";
-    artifactId = "aeron-samples";
-    hash = "sha256-1RHFDMtaAJHKNdz32Aeo6YplvoMDJerQRi10NUyp/OI=";
-  };
-
-  aeronAll_1_41_4 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.4";
-    hash = "sha256-Z06nAaCO1LU6ChNm4YnipuUNgusY7iY6WhV8AeBPRoE=";
-  };
-
-  aeronSamples_1_41_4 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.4";
-    artifactId = "aeron-samples";
-    hash = "sha256-9gyKDu7R/Q8HtkCR5D1ohZnVa1jIOv5Z0lgOcRIumCw=";
-  };
-
-  aeronAll_1_41_3 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.3";
-    hash = "sha256-aQ+oZ6oqi853fZfwRcGpgRsuEAfP7AJsu5C0pfwxlzU=";
-  };
-
-  aeronSamples_1_41_3 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.3";
-    artifactId = "aeron-samples";
-    hash = "sha256-FTiz5IrPoE1zWNjAym4ynjvny0p8uP7QzizK1jCJKgM=";
-  };
-
-  aeronAll_1_41_2 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.2";
-    hash = "sha256-0XSoKbFnhEwOlx0+9cJj/Qf6XAUjtskun9BwIq/WxW8=";
-  };
-
-  aeronSamples_1_41_2 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.2";
-    artifactId = "aeron-samples";
-    hash = "sha256-7ht2Jklvx3cfk2PopRjUVDQ0Uo+5M5262SI91ItS9Ow=";
-  };
-
-  aeronAll_1_41_1 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.1";
-    hash = "sha256-/JufYICrSefm9nGlVcfQHcUkYMnzrZcNDjB8fAfSKGE=";
-  };
-
-  aeronSamples_1_41_1 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.1";
-    artifactId = "aeron-samples";
-    hash = "sha256-6/o1t6/ehYYhMqU6pYQ0uScZhsZTuowr0uwJ3TbmtHk=";
-  };
-
-  aeronAll_1_41_0 = fetchMavenArtifact {
-    inherit groupId;
-    artifactId = "aeron-all";
-    version = "1.41.0";
-    hash = "sha256-g2dFf+htF72ByJCcjKuHtLuehLtjjjpqjvWq1rTkmYg=";
-  };
-
-  aeronSamples_1_41_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.41.0";
-    artifactId = "aeron-samples";
-    hash = "sha256-nUX9JM0p06m0XyH4ugPXQ0+Fc9ydmhJlaND+VUCZ788=";
-  };
-
-  aeronAll_1_40_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.40.0";
-    artifactId = "aeron-all";
-    hash = "sha512-NyhYaQqOWcSBwzwpje6DMAp36CEgGSNXBSdaRrDyP+Fn2Z0nvh5o2czog6GKKtbjH9inYfyyF/21gehfgLF6qA==";
-  };
-
-  aeronSamples_1_40_0 = fetchMavenArtifact {
-    inherit groupId;
-    version = "1.40.0";
-    artifactId = "aeron-samples";
-    hash = "sha512-vyAq4mfLDDyaVk7wcIpPvPcxSt92Ek8mxfuuZwaX+0Wu9oJCpwbnjvS9+bvzcE4qSGxzY6eJIIX6nMdw0LkACg==";
-  };
-
   aeronAll = aeronAll_1_49_0;
   aeronSamples = aeronSamples_1_49_0;
 
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index a36b1788da6e..61f7f13d0450 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,22 +64,6 @@
   x265,
 }:
 
-let
-  # requires libavif 0.x, see https://github.com/aurelienpierreeng/ansel/blob/e2c4a0a60cd80f741dd3d3c6ab72be9ac11234fb/src/CMakeLists.txt#L356
-  libavif_0_11 = libavif.overrideAttrs rec {
-    version = "0.11.1";
-
-    src = fetchFromGitHub {
-      owner = "AOMediaCodec";
-      repo = "libavif";
-      tag = "v${version}";
-      hash = "sha256-mUi0DU99XV3FzUZ8/9uJZU+W3fc6Bk6+y6Z78IRZ9Qs=";
-    };
-
-    patches = [ ];
-    doCheck = false;
-  };
-in
 stdenv.mkDerivation {
   pname = "ansel";
   version = "0-unstable-2026-04-21";
diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
index 45634a9c0947..816330b51777 100644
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
index c50ccb7cd6a6..da042cee4a39 100644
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
diff --git a/pkgs/by-name/bl/blitz/package.nix b/pkgs/by-name/bl/blitz/package.nix
index baecb22da069..5ecff1439cdf 100644
--- a/pkgs/by-name/bl/blitz/package.nix
+++ b/pkgs/by-name/bl/blitz/package.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  inherit (lib) optional optionals;
+  inherit (lib) optional;
 in
 stdenv.mkDerivation rec {
   pname = "blitz++";
diff --git a/pkgs/by-name/ce/celestegame/celeste.nix b/pkgs/by-name/ce/celestegame/celeste.nix
index 2c7900602d20..3df0973d8ae0 100644
--- a/pkgs/by-name/ce/celestegame/celeste.nix
+++ b/pkgs/by-name/ce/celestegame/celeste.nix
@@ -30,7 +30,6 @@
 # The ARM support doesn't seem promising because the builder needs to fetch fmod libraries somehow, which requires an account.
 # Though this whole process of registration and downloading can possibly be automated, this is probably against the TOS.
 let
-  pname = "celeste-unwrapped";
   version = "1.4.0.0";
   downloadPage = "https://maddymakesgamesinc.itch.io/celeste";
   description = "2D platformer game about climing a mountain";
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index e67c0a2749cd..6f819c344481 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -38,7 +38,6 @@
 
 let
   pname = "celeste";
-  phome = "$out/${celesteHomeRelative}";
   executableName = "Celeste";
 
   writableDir' =
diff --git a/pkgs/by-name/ch/chez-racket/package.nix b/pkgs/by-name/ch/chez-racket/package.nix
index 37a0dd0cce7c..b928c245399d 100644
--- a/pkgs/by-name/ch/chez-racket/package.nix
+++ b/pkgs/by-name/ch/chez-racket/package.nix
@@ -30,8 +30,6 @@ let
       "ob"
     else
       throw "Add ${stdenv.hostPlatform.uname.system} to chezOs to enable building chez-racket";
-
-  inherit (stdenv.hostPlatform) system;
   chezSystem = "t${chezArch}${chezOs}";
   # Chez Scheme uses an ad-hoc `configure`, hence we don't use the usual
   # stdenv abstractions.
diff --git a/pkgs/by-name/df/dfmt/package.nix b/pkgs/by-name/df/dfmt/package.nix
index fc12e574dd4a..b3e49bbc7520 100644
--- a/pkgs/by-name/df/dfmt/package.nix
+++ b/pkgs/by-name/df/dfmt/package.nix
@@ -7,7 +7,6 @@
 let
   inherit (python3.pkgs)
     buildPythonApplication
-    pythonOlder
     ;
 in
 buildPythonApplication rec {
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
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 6146ce0d8cc1..7da4e6e41385 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     let
-      inherit (finalAttrs) pname version;
+      inherit (finalAttrs) version;
     in
     fetchurl {
       url = "mirror://savannah/freetype/freetype-${version}.tar.xz";
diff --git a/pkgs/by-name/gs/gsm/package.nix b/pkgs/by-name/gs/gsm/package.nix
index 06f54d66a6f0..e0e3cfa34696 100644
--- a/pkgs/by-name/gs/gsm/package.nix
+++ b/pkgs/by-name/gs/gsm/package.nix
@@ -8,7 +8,7 @@
 
 let
   inherit (stdenv.hostPlatform) isDarwin;
-  inherit (lib) optional optionalString;
+  inherit (lib) optionalString;
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/hc/hci/package.nix b/pkgs/by-name/hc/hci/package.nix
index 2429e32d1d76..28f1d9ee8e3a 100644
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
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 0d2668a79dd9..3ec0fb1c9242 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -63,13 +63,6 @@ let
     hplipPlatforms.${stdenv.hostPlatform.system}
       or (throw "HPLIP not supported on ${stdenv.hostPlatform.system}");
 
-  pluginArches = [
-    "x86_32"
-    "x86_64"
-    "arm32"
-    "arm64"
-  ];
-
 in
 
 python3Packages.buildPythonApplication {
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 1bf942534d48..55985f9a5187 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -52,7 +52,6 @@ let
   inherit (builtins)
     foldl'
     ;
-  inherit (lib.asserts) assertMsg;
   inherit (lib.attrsets) mapAttrsToList;
   inherit (lib.lists)
     concatLists
diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index 17375461d17d..f8e441600dc6 100644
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
 
   wxGTK = wxwidgets_3_2;
   python = python3;
diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index 4666ed47a7da..eed21156d237 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  inherit (lib) optional optionalString;
+  inherit (lib) optional;
 
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/lu/lugaru/package.nix b/pkgs/by-name/lu/lugaru/package.nix
index e32937a32d13..6a5269a520f7 100644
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
index dbf04424be14..e72de05c4459 100644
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
index 4492958821f7..0c22b266f340 100644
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
index f9e1dda4e7ab..7dbf383c8811 100644
--- a/pkgs/by-name/mk/mkl/package.nix
+++ b/pkgs/by-name/mk/mkl/package.nix
@@ -24,7 +24,6 @@ let
   rel = if stdenvNoCC.hostPlatform.isDarwin then "43558" else "46342";
 
   # Intel openmp uses its own versioning.
-  openmpVersion = "2023.1.0";
   openmpRel = "46305";
 
   # Thread Building Blocks release.
diff --git a/pkgs/by-name/mo/mobilizon/mix.nix b/pkgs/by-name/mo/mobilizon/mix.nix
index f62eed115866..59d294c08d1d 100644
--- a/pkgs/by-name/mo/mobilizon/mix.nix
+++ b/pkgs/by-name/mo/mobilizon/mix.nix
@@ -7,7 +7,6 @@
 let
   buildRebar3 = lib.makeOverridable beamPackages.buildRebar3;
   buildMix = lib.makeOverridable beamPackages.buildMix;
-  buildErlangMk = lib.makeOverridable beamPackages.buildErlangMk;
 
   self = packages // (overrides self packages);
 
diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
index 1a2e901ea6e2..66d8bb50baea 100644
--- a/pkgs/by-name/mv/mvnd/package.nix
+++ b/pkgs/by-name/mv/mvnd/package.nix
@@ -19,7 +19,6 @@ let
     x86_64-darwin = "darwin-amd64";
     x86_64-linux = "linux-amd64";
   };
-  inherit (platformMap.${stdenv.system}) os arch;
 in
 
 maven.buildMavenPackage rec {
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 08514fbd6c7c..80aa966954a1 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -31,7 +31,6 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
   inherit (cudaPackages) cuda_nvcc;
 
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index c68a6034eb91..ec584bb48e27 100644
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
diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
index 6cd1c5d2829a..81eac628ebbb 100644
--- a/pkgs/by-name/or/oracle-instantclient/package.nix
+++ b/pkgs/by-name/or/oracle-instantclient/package.nix
@@ -15,7 +15,7 @@
 assert odbcSupport -> unixodbc != null;
 
 let
-  inherit (lib) optional optionals optionalString;
+  inherit (lib) optional optionalString;
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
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
index 7532621379c0..5b13d25e834c 100644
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
index 035fa814b072..025fadfe22b7 100644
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
diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 39bc48ba14d8..7d5cf32849fb 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -7,9 +7,6 @@
   fetchFromGitHub,
   unstableGitUpdater,
 }:
-let
-  pnpm = pnpm_9;
-in
 buildNpmPackage rec {
   pname = "piped";
   version = "0-unstable-2024-11-04";
diff --git a/pkgs/by-name/pr/protoc-gen-elixir/package.nix b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
index 237f52d810c2..048a05cad43a 100644
--- a/pkgs/by-name/pr/protoc-gen-elixir/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  inherit (beamPackages) mixRelease fetchMixDeps erlang;
+  inherit (beamPackages) mixRelease fetchMixDeps;
 in
 mixRelease rec {
   pname = "protoc-gen-elixir";
diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
index 9dd16d489a0c..5e16c7558603 100644
--- a/pkgs/by-name/pu/purescm/package.nix
+++ b/pkgs/by-name/pu/purescm/package.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-  inherit (lib) fileset;
 
   packageLock = builtins.fromJSON (builtins.readFile ./manifests/package-lock.json);
 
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
diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index 988f32c71f08..e2abcdaa1734 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -29,7 +29,6 @@
 }:
 
 let
-  pname = "scopehal-apps";
   version = "0.1.1";
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index 0f5d51a30194..e9fe3533ca00 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -16,14 +16,6 @@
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
 in
 stdenv.mkDerivation {
   pname = "solo5";
diff --git a/pkgs/by-name/sq/squeezelite/package.nix b/pkgs/by-name/sq/squeezelite/package.nix
index 4a217b0a182d..312ac76675fc 100644
--- a/pkgs/by-name/sq/squeezelite/package.nix
+++ b/pkgs/by-name/sq/squeezelite/package.nix
@@ -28,7 +28,7 @@
 }:
 
 let
-  inherit (lib) optional optionals optionalString;
+  inherit (lib) optional optionalString;
 
   pulseSupport = audioBackend == "pulse";
 
diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index f6bfc5daf6bf..05af46bff40d 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -35,7 +35,6 @@ let
     cmakeBool
     cmakeFeature
     optionals
-    optionalString
     ;
 
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
diff --git a/pkgs/by-name/te/teller/package.nix b/pkgs/by-name/te/teller/package.nix
index 1b403d0f0535..500d0205f4b3 100644
--- a/pkgs/by-name/te/teller/package.nix
+++ b/pkgs/by-name/te/teller/package.nix
@@ -10,7 +10,6 @@
 let
   pname = "teller";
   version = "2.0.7";
-  date = "2024-05-19";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index ae59eabb2cf3..c82c18f8b650 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -27,8 +27,6 @@ let
     flags
     nccl
     ;
-
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index cff46786a729..ec76fc3ec3b5 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -30,7 +30,6 @@ let
   # #226165 rewrites cudaStdenv
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
   # Ensures we don't use the stdenv value by accident.
-  stdenv = throw "Use effectiveStdenv instead of stdenv in xgboost derivation.";
 in
 
 effectiveStdenv.mkDerivation rec {
diff --git a/pkgs/by-name/ze/zenn-cli/package.nix b/pkgs/by-name/ze/zenn-cli/package.nix
index 432303a01549..a9c773af97b4 100644
--- a/pkgs/by-name/ze/zenn-cli/package.nix
+++ b/pkgs/by-name/ze/zenn-cli/package.nix
@@ -9,9 +9,6 @@
   pnpmConfigHook,
   testers,
 }:
-let
-  pnpm = pnpm_10;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenn-cli";
   version = "0.2.10";
diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index 12a0ce57d6b9..ad80f1e44287 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -19,7 +19,6 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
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
index bf89298c512d..38aae96b72c9 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -28,7 +28,6 @@
 }@attrs:
 
 let
-  debugInfoFlag = lib.optionalString (enableDebugInfo || erlang.debugInfo) "+debug_info";
 
   shell =
     drv:
diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
index dcb8e8dbd6f4..6119ce2208c5 100644
--- a/pkgs/development/compilers/chicken/5/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/5/eggDerivation.nix
@@ -24,7 +24,6 @@ let
       assert nameVersionAssertion (args ? name && !args ? version);
       lib.getName args.name;
   version = if args ? version then args.version else lib.getVersion args.name;
-  name = if args ? name then args.name else "${args.pname}-${args.version}";
   overrides = callPackage ./overrides.nix { };
   override = if builtins.hasAttr pname overrides then builtins.getAttr pname overrides else lib.id;
 in
diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 888872d7afcc..0e3faa697d5e 100644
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
index 88f33c851ac0..5b0072c6d09c 100644
--- a/pkgs/development/compilers/dotnet/source/default.nix
+++ b/pkgs/development/compilers/dotnet/source/default.nix
@@ -145,9 +145,7 @@ let
             old.passthru
             // (
               let
-                hostRid = systemToDotnetRid base.stdenv.hostPlatform.system;
                 hasILCompiler = base.hasILCompiler || withBaseRuntimes.hasILCompiler;
-                packageName = "runtime.${hostRid}.Microsoft.DotNet.ILCompiler";
                 mergePackages =
                   a: b:
                   let
diff --git a/pkgs/development/compilers/dotnet/source/stage0.nix b/pkgs/development/compilers/dotnet/source/stage0.nix
index ef08f24a024b..f9990b3499f9 100644
--- a/pkgs/development/compilers/dotnet/source/stage0.nix
+++ b/pkgs/development/compilers/dotnet/source/stage0.nix
@@ -96,7 +96,7 @@ let
           old.passthru or { }
           // (
             let
-              inherit (vmr) targetRid updateScript;
+              inherit (vmr) targetRid;
               otherRids = lib.remove targetRid (
                 map (system: dotnetCorePackages.systemToDotnetRid system) vmr.meta.platforms
               );
diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
index eb2fad57c70a..2fd4a1dedaea 100644
--- a/pkgs/development/compilers/factor-lang/mk-factor-application.nix
+++ b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
@@ -7,7 +7,7 @@
   factor-no-gui,
   librsvg,
   gdk-pixbuf,
-}@initAttrs:
+}:
 
 drvArgs:
 
diff --git a/pkgs/development/compilers/factor-lang/mk-vocab.nix b/pkgs/development/compilers/factor-lang/mk-vocab.nix
index 3d929498fbac..fa65ec4e7425 100644
--- a/pkgs/development/compilers/factor-lang/mk-vocab.nix
+++ b/pkgs/development/compilers/factor-lang/mk-vocab.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-}@initAttrs:
+}:
 
 drvArgs:
 
diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
index 26fa34c03c30..dfc8ba5d74ee 100644
--- a/pkgs/development/compilers/gcc/all.nix
+++ b/pkgs/development/compilers/gcc/all.nix
@@ -9,7 +9,7 @@
   isl_0_20,
   noSysDirs,
   wrapCC,
-}@args:
+}:
 
 let
   versions = import ./versions.nix;
@@ -17,7 +17,6 @@ let
     majorMinorVersion:
     let
       majorVersion = lib.versions.major majorMinorVersion;
-      atLeast = lib.versionAtLeast majorMinorVersion;
       attrName = "gcc${lib.replaceStrings [ "." ] [ "" ] majorMinorVersion}";
       pkg = lib.lowPrio (
         wrapCC (
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index e2c735c0751f..dd5821935b7c 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -48,7 +48,6 @@ assert !enablePlugin -> disableGdbPlugin;
 
 let
   inherit (stdenv)
-    buildPlatform
     hostPlatform
     targetPlatform
     ;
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
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..f3ff9c9f2366 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -59,9 +59,6 @@
 let
   inherit (lib)
     callPackageWith
-    filter
-    getBin
-    maintainers
     makeLibraryPath
     makeSearchPathOutput
     mapAttrs
@@ -71,7 +68,6 @@ let
     optionalString
     pipe
     platforms
-    versionAtLeast
     versions
     ;
 
@@ -79,8 +75,6 @@ let
   version = gccVersions.fromMajorMinor majorMinorVersion;
 
   majorVersion = versions.major version;
-  atLeast14 = versionAtLeast version "14";
-  is14 = majorVersion == "14";
   is13 = majorVersion == "13";
 
   # releases have a form: MAJOR.MINOR.MICRO, like 14.2.1
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 2e412802742e..da9df9de18f1 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -30,7 +30,6 @@ let
   atLeast14 = lib.versionAtLeast version "14";
   is15 = majorVersion == "15";
   is14 = majorVersion == "14";
-  is13 = majorVersion == "13";
 
   # We only apply these patches when building a native toolchain for
   # aarch64-darwin, as it breaks building a foreign one:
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
index 2b66c97aa3ae..13c99f152f17 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -390,7 +390,7 @@ assert lib.assertMsg (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
   "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
 
 let
-  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+  inherit (stdenv) hostPlatform targetPlatform;
 
   # TODO(@Ericson2314) Make unconditional
   targetPrefix = lib.optionalString (
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 12e989a2b0d5..9614c339e093 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -57,7 +57,7 @@ let
   # use clean up the `cmakeFlags` rats nest below.
   haveLibcxx = stdenv.cc.libcxx != null;
   isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
-  inherit (stdenv.hostPlatform) isMusl isAarch64 isWindows;
+  inherit (stdenv.hostPlatform) isMusl isWindows;
   noSanitizers = !haveLibc || bareMetal || isMusl || isDarwinStatic || isWindows;
 in
 
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index d074173a8143..a88c117dd5db 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -57,7 +57,6 @@ let
     optional
     optionals
     optionalString
-    strings
     concatStrings
     ;
   pname = concatStrings [
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/support.nix b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
index 0ddab549b98d..0de55ee29207 100644
--- a/pkgs/development/compilers/swift/swiftpm2nix/support.nix
+++ b/pkgs/development/compilers/swift/swiftpm2nix/support.nix
@@ -7,7 +7,6 @@ let
   inherit (lib)
     concatStrings
     listToAttrs
-    makeOverridable
     mapAttrsToList
     nameValuePair
     ;
diff --git a/pkgs/development/coq-modules/TypedExtraction/default.nix b/pkgs/development/coq-modules/TypedExtraction/default.nix
index 3c9dcfd32e5f..dcd64c8be810 100644
--- a/pkgs/development/coq-modules/TypedExtraction/default.nix
+++ b/pkgs/development/coq-modules/TypedExtraction/default.nix
@@ -10,10 +10,8 @@
 }:
 
 let
-  pname = "TypedExtraction";
   repo = "rocq-typed-extraction";
   owner = "peregrine-project";
-  domain = "github.com";
 
   inherit version;
   defaultVersion =
diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
index 0df390b8a9ee..0d544d1ecbf9 100644
--- a/pkgs/development/coq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
@@ -9,7 +9,7 @@
   single ? false,
   coq,
   version ? null,
-}@args:
+}:
 
 let
   repo = "analysis";
diff --git a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
index a4c3ee1a377c..85c6396f95a5 100644
--- a/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
+++ b/pkgs/development/coq-modules/mathcomp-tarjan/default.nix
@@ -5,7 +5,7 @@
   mathcomp-fingroup,
   lib,
   version ? null,
-}@args:
+}:
 
 mkCoqDerivation {
 
diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
index 86898967dd71..4d2d391877bf 100644
--- a/pkgs/development/coq-modules/metacoq/default.nix
+++ b/pkgs/development/coq-modules/metacoq/default.nix
@@ -5,7 +5,7 @@
   coq,
   equations,
   version ? null,
-}@args:
+}:
 
 let
   repo = "metacoq";
diff --git a/pkgs/development/coq-modules/metarocq/default.nix b/pkgs/development/coq-modules/metarocq/default.nix
index c0919ce79d9e..8fd97b6d4f69 100644
--- a/pkgs/development/coq-modules/metarocq/default.nix
+++ b/pkgs/development/coq-modules/metarocq/default.nix
@@ -7,7 +7,7 @@
   ExtLib,
   stdlib,
   version ? null,
-}@args:
+}:
 
 let
   repo = "metarocq";
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef0381a6c58b..e64a273fc506 100644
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
index 0c6c30554097..bc31849b493e 100644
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
index e8d85a3e120b..285f8313e3df 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -281,7 +281,6 @@ let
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
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 9f3d064ceeb1..e2238526a823 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -260,8 +260,6 @@ let
     # don't rely on detecting glibc-isms.
     ++ lib.optional stdenv.hostPlatform.isLinux "ac_cv_func_lchmod=no"
     ++ lib.optional static "LDFLAGS=-static";
-
-  strictDeps = true;
   buildInputs =
     lib.optional (stdenv ? cc && stdenv.cc.libc != null) stdenv.cc.libc
     ++ [
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index e9b414ebb8db..c1e70f2d47df 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -133,7 +133,6 @@ let
     getLib
     optionals
     optionalString
-    replaceStrings
     ;
 
   withLibxcrypt =
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 5f4ac7b84645..707a7d22343a 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -40,7 +40,6 @@ let
     flip
     getName
     hasSuffix
-    head
     isBool
     max
     optional
@@ -48,7 +47,6 @@ let
     optionals
     optionalString
     removePrefix
-    splitString
     stringLength
     ;
 
diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 6310aff338aa..dbf0355d51cd 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -388,7 +388,6 @@ let
     optionals
     optionalString
     enableFeature
-    versionOlder
     versionAtLeast
     ;
 in
diff --git a/pkgs/development/libraries/gtksourceview/4.x.nix b/pkgs/development/libraries/gtksourceview/4.x.nix
index aa57a11453f7..7c364d2a326a 100644
--- a/pkgs/development/libraries/gtksourceview/4.x.nix
+++ b/pkgs/development/libraries/gtksourceview/4.x.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     let
-      inherit (finalAttrs) pname version;
+      inherit (finalAttrs) version;
     in
     fetchurl {
       url = "mirror://gnome/sources/gtksourceview/${lib.versions.majorMinor version}/gtksourceview-${version}.tar.xz";
diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
index 7714dc4e5956..18a6402d200d 100644
--- a/pkgs/development/libraries/hyphen/dictionaries.nix
+++ b/pkgs/development/libraries/hyphen/dictionaries.nix
@@ -10,9 +10,6 @@
 }:
 
 let
-  libreofficeRepository = "https://anongit.freedesktop.org/git/libreoffice/dictionaries.git";
-  libreofficeCommit = "9e27d044d98e65f89af8c86df722a77be827bdc8";
-  libreofficeSubdir = "de";
 
   # this does not assume any structure for dictFilePath and readmeFilePath
   mkDictFromLibreofficeGitCustom =
diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index bb6167d37bc7..0a2548b0d3e3 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -44,7 +44,7 @@
         postInstall ? "",
         components ? [ "default" ],
         ...
-      }@args:
+      }:
       let
         shortName = name: builtins.elemAt (lib.splitString "." name) 3;
       in
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 3e81c8a5b008..7a215eea2762 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -107,7 +107,6 @@ let
 
   # It's necessary to consistently use backendStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index 4cb0c4260e6c..27fe6433a90a 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -16,7 +16,6 @@
 }@inputs:
 
 let
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
 in
 effectiveStdenv.mkDerivation rec {
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index 8441f9e90f56..7fa08a058c27 100644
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
index 9de406ee736d..196dc3125279 100644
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
diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
index 036a7df3655e..9f6a394a2632 100644
--- a/pkgs/development/mobile/androidenv/examples/shell.nix
+++ b/pkgs/development/mobile/androidenv/examples/shell.nix
@@ -111,12 +111,6 @@ let
 
   androidSdk = androidComposition.androidsdk;
   platformTools = androidComposition.platform-tools;
-  firstSdkVersion = lib.foldl' (
-    s: x: if lib.strings.compareVersions (toString x) s < 0 then toString x else s
-  ) "100" androidComposition.platformVersions;
-  latestSdkVersion = lib.foldl' (
-    s: x: if lib.strings.compareVersions (toString x) s > 0 then toString x else s
-  ) "0" androidComposition.platformVersions;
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
index 449665d68b02..860f8701b054 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -61,7 +61,6 @@ let
 
   # It's necessary to consistently use backendStdenv when building with CUDA
   # support, otherwise we get libstdc++ errors downstream
-  stdenv = throw "Use effectiveStdenv instead";
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
 
   meta = {
diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
index b498025b26d3..53ed77c363bd 100644
--- a/pkgs/development/python-modules/pixelmatch/default.nix
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -7,10 +7,6 @@
   pytestCheckHook,
   pytest-benchmark,
 }:
-let
-  owner = "whtsky";
-  repo = "pixelmatch-py";
-in
 buildPythonPackage rec {
   pname = "pixelmatch";
   version = "0.4.0";
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index b4bb2b5ab9cb..197143297739 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -44,8 +44,6 @@ let
   version = "1.36.1";
 
   # Hide symbols to prevent accidental use
-  rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
-  jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
 in
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 0f5f5d57137e..67b6d467bca0 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -115,8 +115,6 @@ let
     ;
   inherit (cudaPackages) cudnn flags nccl;
 
-  triton = throw "python3Packages.torch: use _tritonEffective instead of triton to avoid divergence";
-
   setBool = v: if v then "1" else "0";
 
   # https://github.com/pytorch/pytorch/blob/v2.11.0/torch/utils/cpp_extension.py#L2569-L2572
diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 9271b6eb8001..eb13cca60116 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -37,7 +37,6 @@ assert libmathdxSupport -> cudaSupport;
 
 let
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
-  stdenv = throw "Use effectiveStdenv instead of stdenv directly, as it may be replaced by cudaPackages.backendStdenv";
 
   libmathdx = callPackage ./libmathdx.nix { };
 in
diff --git a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
index 192af0870312..6c4b2ae67918 100644
--- a/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-analysis/default.nix
@@ -8,7 +8,7 @@
   single ? false,
   rocq-core,
   version ? null,
-}@args:
+}:
 
 let
   repo = "analysis";
diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index 36c5124f3a8a..a5218515c7d1 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -22,7 +22,7 @@ in
   # redirect stdout to stderr to allow the update script to be used with update script combinators
   silent ? true,
   useBwrap ? stdenv.hostPlatform.isLinux,
-}@attrs:
+}:
 
 let
   data' =
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 070a37f8f0ad..6a59cd96c6f1 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -69,7 +69,6 @@
 let
 
   majorVersion = lib.versions.major version;
-  minorVersion = lib.versions.minor version;
 
   pname = "nodejs-slim";
 
diff --git a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
index 4e675d91d22f..2ca45a96ee5e 100644
--- a/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
+++ b/pkgs/os-specific/darwin/by-name/io/iosSdkPkgs/package.nix
@@ -16,12 +16,6 @@
   targetIosSdkPkgs ? targetPackages.darwin.iosSdkPkgs or iosSdkPkgs,
 }:
 
-let
-
-  minSdkVersion = stdenv.targetPlatform.minSdkVersion or "9.0";
-
-in
-
 rec {
   sdk = rec {
     name = "ios-sdk";
diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 08569929b794..18a95396f976 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
         toUpper
         splitString
         last
-        listToAttrs
         pipe
         ;
       inherit (builtins) map;
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 336c70e2e29e..fae29b9719a6 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -341,17 +341,6 @@ lib.makeOverridable (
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
               versionDoesNotDependOnPatchesEtc =
                 builtins.seq
                   (import ./generic.nix args' (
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
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index ecdc9fd765d2..f2b82db40da4 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -25,17 +25,9 @@ let
   selectHighestVersion = a: b: if lib.versionOlder a.version b.version then b else a;
 
   # https://forums.developer.nvidia.com/t/linux-6-7-3-545-29-06-550-40-07-error-modpost-gpl-incompatible-module-nvidia-ko-uses-gpl-only-symbol-rcu-read-lock/280908/19
-  rcu_patch = fetchpatch {
-    url = "https://github.com/gentoo/gentoo/raw/c64caf53/x11-drivers/nvidia-drivers/files/nvidia-drivers-470.223.02-gpl-pfn_valid.patch";
-    hash = "sha256-eZiQQp2S/asE7MfGvfe6dA/kdCvek9SYa/FFGp24dVg=";
-  };
 
   # Fixes drm device not working with linux 6.12
   # https://github.com/NVIDIA/open-gpu-kernel-modules/issues/712
-  drm_fop_flags_linux_612_patch = fetchpatch {
-    url = "https://github.com/Binary-Eater/open-gpu-kernel-modules/commit/8ac26d3c66ea88b0f80504bdd1e907658b41609d.patch";
-    hash = "sha256-+SfIu3uYNQCf/KXhv4PWvruTVKQSh4bgU1moePhe57U=";
-  };
 
   # Source corresponding to https://aur.archlinux.org/packages/nvidia-390xx-dkms
   aurPatches = fetchgit {
@@ -45,12 +37,6 @@ let
   };
 
   # https://github.com/NVIDIA/open-gpu-kernel-modules/issues/840
-  gpl_symbols_linux_615_patch = fetchpatch {
-    url = "https://github.com/CachyOS/kernel-patches/raw/914aea4298e3744beddad09f3d2773d71839b182/6.15/misc/nvidia/0003-Workaround-nv_vm_flags_-calling-GPL-only-code.patch";
-    hash = "sha256-YOTAvONchPPSVDP9eJ9236pAPtxYK5nAePNtm2dlvb4=";
-    stripLen = 1;
-    extraPrefix = "kernel/";
-  };
 
   kernel_6_19_patch = fetchpatch {
     url = "https://github.com/CachyOS/CachyOS-PKGBUILDS/raw/d5629d64ac1f9e298c503e407225b528760ffd37/nvidia/nvidia-utils/kernel-6.19.patch";
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 0e0c9368fab1..d69fe64dcfe9 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -36,13 +36,11 @@ let
     toINIWithGlobalSection
     toKeyValue
     toLua
-    mkLuaInline
     ;
 
   inherit (lib.types)
     serializableValueWith
     attrsOf
-    atom
     bool
     coercedTo
     either
@@ -349,7 +347,7 @@ optionalAttrs allowAliases aliases
           {
             listsAsDuplicateKeys ? false,
             ...
-          }@args:
+          }:
           let
             atom = iniAtom {
               inherit listsAsDuplicateKeys;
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
index e432fc366296..fcbd8133d061 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -186,32 +186,28 @@ in
     };
   };
 
-  search-guard =
-    let
-      majorVersion = lib.head (builtins.splitVersion esVersion);
-    in
-    esPlugin rec {
-      pluginName = "search-guard";
-      version =
-        # https://docs.search-guard.com/latest/search-guard-versions
-        if esVersion == "7.17.27" then
-          "${esVersion}-53.10.0"
-        else
-          throw "unsupported version ${esVersion} for plugin ${pluginName}";
-      src =
-        if esVersion == "7.17.27" then
-          fetchurl {
-            url = "https://maven.search-guard.com/search-guard-suite-release/com/floragunn/search-guard-suite-plugin/${version}/search-guard-suite-plugin-${version}.zip";
-            hash = "sha256-M1yJ8OD+mDq2uEiK6pvsMxUQMrg6o5A4xEPX8nDt1Rs=";
-          }
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-      meta = {
-        homepage = "https://search-guard.com";
-        description = "Elasticsearch plugin that offers encryption, authentication, and authorisation";
-        license = lib.licenses.asl20;
-      };
+  search-guard = esPlugin rec {
+    pluginName = "search-guard";
+    version =
+      # https://docs.search-guard.com/latest/search-guard-versions
+      if esVersion == "7.17.27" then
+        "${esVersion}-53.10.0"
+      else
+        throw "unsupported version ${esVersion} for plugin ${pluginName}";
+    src =
+      if esVersion == "7.17.27" then
+        fetchurl {
+          url = "https://maven.search-guard.com/search-guard-suite-release/com/floragunn/search-guard-suite-plugin/${version}/search-guard-suite-plugin-${version}.zip";
+          hash = "sha256-M1yJ8OD+mDq2uEiK6pvsMxUQMrg6o5A4xEPX8nDt1Rs=";
+        }
+      else
+        throw "unsupported version ${version} for plugin ${pluginName}";
+    meta = {
+      homepage = "https://search-guard.com";
+      description = "Elasticsearch plugin that offers encryption, authentication, and authorisation";
+      license = lib.licenses.asl20;
     };
+  };
 }
 // lib.optionalAttrs config.allowAliases {
   analysis-lemmagen = throw "elasticsearchPlugins.analysis-lemmagen has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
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
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index e651e012d34e..d4f3830d738d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -16,12 +16,10 @@ let
     filter
     findFirst
     getName
-    isDerivation
     length
     concatMap
     mutuallyExclusive
     optional
-    optionalString
     isAttrs
     isString
     warn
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
index fe00383b5af6..bb0b2a311d88 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -154,7 +154,6 @@ let
     }:
     let
       stackClashStr = "Stack clash protection: yes";
-      expectFailureClause = lib.optionalString expectFailure " && echo 'ERROR: Expected hardening-check to fail, but it passed!' >&2 && false";
     in
     runCommandCC "check-test-bin"
       {
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 5e6fe09b7890..0f86cf82f0ff 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -147,52 +147,6 @@ let
       };
     };
 
-  tests-fetchgit =
-    let
-      src-with-sha256 = pkgs.fetchgit {
-        url = "https://example.com/source.git";
-        sha256 = lib.fakeSha256;
-      };
-    in
-    {
-      test-fetchgit-hash-compat = {
-        expr = {
-          inherit (src-with-sha256)
-            outputHash
-            outputHashAlgo
-            ;
-        };
-        expected = {
-          outputHash = lib.fakeSha256;
-          outputHashAlgo = "sha256";
-        };
-      };
-      test-fetchgit-overrideAttrs-hash = {
-        expr = {
-          inherit (src-with-sha256.overrideAttrs { hash = pkgs.nix.src.hash; })
-            outputHash
-            outputHashAlgo
-            ;
-        };
-        expected = {
-          outputHash = pkgs.nix.src.hash;
-          outputHashAlgo = null;
-        };
-      };
-      test-fetchurl-overrideAttrs-hash-empty = {
-        expr = {
-          inherit (src-with-sha256.overrideAttrs { hash = ""; })
-            outputHash
-            outputHashAlgo
-            ;
-        };
-        expected = {
-          outputHash = lib.fakeHash;
-          outputHashAlgo = null;
-        };
-      };
-    };
-
   tests-fetchurl =
     let
       src-with-sha256 = pkgs.fetchurl {
diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
index 75e8ee2c2af4..8718e1a5c464 100644
--- a/pkgs/test/vim/default.nix
+++ b/pkgs/test/vim/default.nix
@@ -4,12 +4,6 @@
   vim-full,
   vimPlugins,
 }:
-let
-  inherit (vimUtils) buildVimPlugin;
-
-  packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
-
-in
 lib.recurseIntoAttrs {
   vim_empty_config = vimUtils.vimrcFile {
     beforePlugins = "";
diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index 1172173dd326..0bcce7dc4a47 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -31,7 +31,6 @@
 
 let
   inherit (lib)
-    optional
     optionals
     optionalString
     optionalAttrs
diff --git a/pkgs/tools/misc/graylog/plugins.nix b/pkgs/tools/misc/graylog/plugins.nix
index 49ae37312f11..cf8c88806e14 100644
--- a/pkgs/tools/misc/graylog/plugins.nix
+++ b/pkgs/tools/misc/graylog/plugins.nix
@@ -9,8 +9,6 @@
 let
   inherit (lib)
     licenses
-    maintainers
-    platforms
     sourceTypes
     ;
 
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 0507bab15ca4..5e65e37eee52 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -28,7 +28,7 @@
 assert !cppSupport || !mpiSupport;
 
 let
-  inherit (lib) optional optionals;
+  inherit (lib) optional;
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 36e5e868b48c..ab8710659a00 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -17,12 +17,7 @@ let
   broken = lib.addMetaAttrs { broken = true; };
   skipTests = pkg: old: { doCheck = false; };
   # debugging
-  showLibs = pkg: old: { preCheck = "echo $CHEZSCHEMELIBDIRS"; };
-  runTests = pkg: old: { doCheck = true; };
   brokenOnAarch64 = _: lib.addMetaAttrs { broken = stdenv.hostPlatform.isAarch64; };
-  brokenOnx86_64Darwin = lib.addMetaAttrs {
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
-  };
   brokenOnDarwin = lib.addMetaAttrs { broken = stdenv.hostPlatform.isDarwin; };
 in
 {
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index de0556356e53..9726ebd57ed4 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -139,11 +139,6 @@ let
   # upstream backport (same diff on every maintenance branch after
   # fetchpatch strips metadata).  Nix 2.34.4+ and the git snapshot
   # already include the fix in their tagged source.
-  lowdown30Patch = pkgs.fetchpatch {
-    name = "nix-lowdown-3.0-support.patch";
-    url = "https://github.com/NixOS/nix/commit/472c35c561bd9e8db1465e0677f1efe2cb88c568.patch";
-    hash = "sha256-ZCQgI/euBN8t9rgdCsGRgrcEWG3T5MUc+bQc4tIcHuI=";
-  };
 
   # Lowdown 3.0 compatibility patch for nix 2.28 and 2.30, which have a
   # different markdown.cc layout (no LOWDOWN_TERM_NORELLINK branch) and
diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
index 872fb4f820b1..37be871a5c2c 100644
--- a/pkgs/tools/security/ghidra/build-extension.nix
+++ b/pkgs/tools/security/ghidra/build-extension.nix
@@ -79,7 +79,7 @@ let
         pname,
         meta ? { },
         ...
-      }@args:
+      }:
       {
         installPhase = ''
           runHook preInstall
diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index 439c25c9d95e..d869092e08ad 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -17,10 +17,6 @@ let
   ];
   # these GPU families are partially supported upstream, they are also tricky to build in nixpkgs
   # volunteers with specific hardware needed to build and test these package variants
-  additionalGPUFamilies = [
-    "ascend"
-    "tpu"
-  ];
   defaultSupport = builtins.listToAttrs (
     # apple can only build on darwin, and it can't build everything else, and vice versa
     map (gpu: {
diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 609a13602b17..102dc578a0b2 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -13,12 +13,6 @@ let
   withCommas = lib.replaceStrings [ "." ] [ "," ];
 
   # simulate "haxelib dev $libname ."
-  simulateHaxelibDev = libname: ''
-    devrepo=$(mktemp -d)
-    mkdir -p "$devrepo/${withCommas libname}"
-    echo $(pwd) > "$devrepo/${withCommas libname}/.dev"
-    export HAXELIB_PATH="$HAXELIB_PATH:$devrepo"
-  '';
 
   installLibHaxe =
     {
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a2752b27a94a..fb5e3498c376 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -27,20 +27,6 @@ let
     vanillaPackages
     rpiPackages
     ;
-
-  markBroken =
-    drv:
-    drv.overrideAttrs (
-      {
-        meta ? { },
-        ...
-      }:
-      {
-        meta = meta // {
-          broken = true;
-        };
-      }
-    );
 in
 {
   kernelPatches = callPackage ../os-specific/linux/kernel/patches.nix { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 586c53211817..89345cd4617a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28,7 +28,7 @@ self:
 # cpan2nix assumes that perl-packages.nix will be used only with perl 5.30.3 or above
 assert lib.versionAtLeast perl.version "5.30.3";
 let
-  inherit (lib) maintainers teams;
+  inherit (lib) maintainers;
 
 in
 with self;
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 5aa0829e2cf1..e264d1cf8590 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -47,7 +47,6 @@ let
     linux
     mapTestOnCross
     pkgsForCross
-    unix
     ;
 
   inherit (release-lib.lib)
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index e1ee81dc258c..6bbcc48ee651 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -20,7 +20,6 @@ let
   inherit (lib)
     addMetaAttrs
     any
-    derivations
     filter
     flip
     genAttrs
@@ -28,8 +27,6 @@ let
     hydraJob
     id
     isDerivation
-    lists
-    maintainers
     mapAttrs
     mapAttrs'
     mapAttrsRecursive
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 089094edd990..921e0e21bcc0 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -86,7 +86,6 @@ let
     id
     isDerivation
     optionals
-    recursiveUpdate
     ;
 
   inherit (release-lib.lib.attrsets) unionOfDisjoint;
diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 2ade962e5d85..28b7ae323956 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -11,16 +11,6 @@
   nixpkgsFun,
   overlays,
 }:
-let
-  makeLLVMParsedPlatform =
-    parsed:
-    (
-      parsed
-      // {
-        abi = lib.systems.parse.abis.llvm;
-      }
-    );
-in
 self: super: {
   pkgsLLVM = nixpkgsFun {
     overlays = [

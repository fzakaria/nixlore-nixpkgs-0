From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: remove `preferLocalBuild = true`
Date: Wed, 05 Nov 2025 17:10:06 +0000
Message-ID: <458878.patch.de8eb56a6616@nixpkgs.nixlore.dev>
In-Reply-To: <458878@nixpkgs.nixlore.dev>
References: <458878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458878/commits/de8eb56a66166f06b0c6182600003f647d492576
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix                     | 313 +++++++++---------
 nixos/lib/testing/driver.nix                  |   2 +-
 nixos/modules/config/console.nix              |   4 +-
 nixos/modules/config/fonts/fontconfig.nix     | 107 +++---
 nixos/modules/config/fonts/fontdir.nix        |   2 +-
 nixos/modules/config/malloc.nix               |   2 +-
 .../video/uvcvideo/uvcdynctrl-udev-rules.nix  |   2 +-
 nixos/modules/i18n/input-method/default.nix   |   4 +-
 nixos/modules/installer/cd-dvd/channel.nix    |  28 +-
 nixos/modules/misc/man-db.nix                 |   2 +-
 nixos/modules/programs/firejail.nix           |   2 +-
 nixos/modules/programs/fish.nix               |   2 +-
 nixos/modules/security/doas.nix               |   2 +-
 nixos/modules/security/sudo-rs.nix            |   2 +-
 nixos/modules/security/sudo.nix               |   2 +-
 nixos/modules/security/wrappers/default.nix   |  50 ++-
 .../buildkite-agents.nix                      |  12 +-
 .../services/databases/hbase-standalone.nix   |   2 +-
 .../services/display-managers/default.nix     |  44 ++-
 .../modules/services/games/archisteamfarm.nix |  27 +-
 nixos/modules/services/hardware/acpid.nix     |   2 +-
 nixos/modules/services/hardware/udev.nix      |   4 +-
 nixos/modules/services/logging/awstats.nix    |   2 +-
 .../modules/services/logging/journalwatch.nix |  15 +-
 nixos/modules/services/logging/logcheck.nix   |   2 +-
 nixos/modules/services/logging/logstash.nix   |   2 +-
 nixos/modules/services/mail/opensmtpd.nix     |   2 +-
 .../services/matrix/appservice-irc.nix        |   1 -
 nixos/modules/services/misc/ananicy.nix       |  35 +-
 nixos/modules/services/misc/gitolite.nix      |   2 +-
 nixos/modules/services/misc/radicle.nix       |   2 +-
 nixos/modules/services/misc/renovate.nix      |   2 +-
 .../services/misc/taskserver/default.nix      |   2 +-
 nixos/modules/services/monitoring/apcupsd.nix |   4 +-
 .../modules/services/monitoring/graphite.nix  |   2 +-
 .../modules/services/monitoring/librenms.nix  |   2 +-
 nixos/modules/services/monitoring/nagios.nix  |   4 +-
 nixos/modules/services/monitoring/netdata.nix |   2 +-
 .../monitoring/prometheus/default.nix         |   2 +-
 .../prometheus/exporters/blackbox.nix         |   2 +-
 .../monitoring/prometheus/exporters/snmp.nix  |   2 +-
 .../services/monitoring/scollector.nix        |   2 +-
 nixos/modules/services/monitoring/uptime.nix  |   2 +-
 .../network-filesystems/openafs/client.nix    |   4 +-
 .../modules/services/networking/dnscache.nix  |   2 +-
 nixos/modules/services/networking/ferm.nix    |   2 +-
 .../services/networking/hylafax/systemd.nix   |   5 +-
 nixos/modules/services/networking/jool.nix    |   2 +-
 nixos/modules/services/networking/ngircd.nix  |   2 -
 .../modules/services/networking/thelounge.nix |  19 +-
 nixos/modules/services/networking/unbound.nix |  28 +-
 nixos/modules/services/networking/xrdp.nix    |   2 +-
 nixos/modules/services/printing/cupsd.nix     |  31 +-
 nixos/modules/services/scheduling/cron.nix    |   2 +-
 nixos/modules/services/web-apps/akkoma.nix    |  53 ++-
 .../modules/services/web-apps/mattermost.nix  |   4 +-
 nixos/modules/services/web-apps/mediawiki.nix |   2 +-
 nixos/modules/services/web-apps/nextcloud.nix |  37 +--
 nixos/modules/services/web-apps/stash.nix     |   2 +-
 .../web-servers/apache-httpd/default.nix      |   2 +-
 .../services/web-servers/phpfpm/default.nix   |   2 +-
 .../services/x11/window-managers/xmonad.nix   |   2 +-
 nixos/modules/services/x11/xserver.nix        |   4 +-
 nixos/modules/system/activation/top-level.nix |   2 +-
 .../boot/loader/systemd-boot/systemd-boot.nix |  21 +-
 nixos/modules/system/boot/stage-1.nix         |   6 +-
 nixos/modules/system/boot/systemd.nix         |   2 +-
 nixos/modules/tasks/filesystems/vboxsf.nix    |   2 +-
 nixos/modules/tasks/network-interfaces.nix    |   2 +-
 .../modules/virtualisation/podman/default.nix |   4 +-
 nixos/modules/virtualisation/qemu-vm.nix      |   2 +-
 nixos/release.nix                             |   4 +-
 nixos/tests/activation/bashless-closure.nix   |   4 -
 nixos/tests/apparmor/default.nix              |   2 +-
 nixos/tests/hydra/common.nix                  |   1 -
 nixos/tests/installer.nix                     |   1 -
 nixos/tests/qemu-vm-store.nix                 |   1 -
 .../android-studio-for-platform/common.nix    |   2 +-
 .../editors/android-studio/common.nix         |   2 +-
 .../editors/emacs/build-support/wrapper.nix   |   2 -
 .../editors/jetbrains/bin/linux.nix           | 243 +++++++-------
 .../editors/neovim/gnvim/wrapper.nix          |   2 -
 pkgs/applications/editors/neovim/wrapper.nix  |   2 -
 .../editors/vim/plugins/overrides.nix         |   4 +-
 .../graphics/inkscape/extensions.nix          |   2 -
 pkgs/applications/misc/blucontrol/wrapper.nix |   1 -
 .../networking/browsers/firefox/wrapper.nix   |   2 -
 .../networking/browsers/palemoon/bin.nix      |   2 -
 .../networking/cluster/helm/wrapper.nix       |   2 -
 .../remote/citrix-workspace/generic.nix       |   2 +-
 .../networking/remote/teamviewer/default.nix  |   1 -
 .../science/math/wolfram-engine/default.nix   |   3 -
 .../version-management/p4v/linux.nix          |   1 -
 pkgs/applications/video/mpv/scripts.nix       |   4 +-
 .../video/mpv/scripts/buildLua.nix            |   1 -
 .../virtualization/cri-o/wrapper.nix          |   2 -
 .../window-managers/taffybar/default.nix      |   3 -
 .../window-managers/wayfire/wrapper.nix       |   2 -
 .../window-managers/xmonad/wrapper.nix        |   3 -
 pkgs/build-support/binary-cache/default.nix   |   2 -
 .../bintools-wrapper/default.nix              |   2 -
 .../build-support/build-fhsenv-chroot/env.nix |   2 +-
 pkgs/build-support/buildenv/default.nix       |   2 +-
 pkgs/build-support/cc-wrapper/default.nix     |   2 -
 pkgs/build-support/closure-info.nix           |   2 -
 pkgs/build-support/docker/default.nix         |   8 +-
 .../docker/nix-prefetch-docker.nix            |   2 -
 pkgs/build-support/fetchdocker/default.nix    |   1 -
 .../fetchdocker/generic-fetcher.nix           |   2 -
 pkgs/build-support/fetchfossil/default.nix    |   2 +-
 pkgs/build-support/fetchgitlocal/default.nix  |   4 +-
 pkgs/build-support/fetchgx/default.nix        |   1 -
 .../fetchrepoproject/default.nix              |   1 -
 pkgs/build-support/fetchs3/default.nix        |   2 -
 pkgs/build-support/fetchurl/default.nix       |   2 +-
 pkgs/build-support/mkshell/default.nix        |   1 -
 .../pkg-config-wrapper/default.nix            |   2 -
 .../references-by-popularity/default.nix      |   2 +-
 pkgs/build-support/release/default.nix        |   4 +-
 .../replace-vars/replace-vars-with.nix        |   1 -
 .../rust/rustc-wrapper/default.nix            |   2 +-
 .../arrayUtilities/isDeclaredArray/tests.nix  |   2 +-
 .../arrayUtilities/isDeclaredMap/tests.nix    |   2 +-
 pkgs/build-support/substitute/substitute.nix  |   2 +-
 pkgs/by-name/ad/adapta-gtk-theme/package.nix  |   2 -
 pkgs/by-name/al/alacritty-theme/package.nix   |   1 -
 .../budgie-desktop-with-plugins/package.nix   |   2 -
 .../bu/budgie-gsettings-overrides/package.nix |   2 +-
 pkgs/by-name/bu/buildah/package.nix           |   2 -
 .../cinnamon-gsettings-overrides/package.nix  |   2 +-
 pkgs/by-name/cl/clearlooks-phenix/package.nix |   2 -
 .../by-name/do/dotnetbuildhelpers/package.nix |   2 +-
 pkgs/by-name/fa/factorio/package.nix          |   1 -
 pkgs/by-name/fa/factorio/utils.nix            |   2 -
 pkgs/by-name/ge/geant4/datasets.nix           |   1 -
 pkgs/by-name/ge/geogebra/package.nix          |   4 -
 pkgs/by-name/gn/gnome-panel/wrapper.nix       |   2 -
 pkgs/by-name/gr/gradle-completion/package.nix |   4 -
 pkgs/by-name/lh/lhapdf/pdf_sets.nix           |   2 -
 pkgs/by-name/ma/mathematica/generic.nix       |   3 -
 pkgs/by-name/mu/mullvad-browser/package.nix   |   2 -
 pkgs/by-name/ne/neovim-qt/package.nix         |   2 -
 pkgs/by-name/ne/nexus/package.nix             |   2 -
 pkgs/by-name/ni/nim-2_2/package.nix           |   2 +-
 .../on/onlyoffice-documentserver/package.nix  |   2 -
 pkgs/by-name/pa/paper-gtk-theme/package.nix   |   2 -
 pkgs/by-name/ph/phoc/package.nix              |   2 +-
 pkgs/by-name/pu/purpur/package.nix            |   2 -
 pkgs/by-name/ro/rofi/package.nix              |   1 -
 pkgs/by-name/sc/schemacrawler/package.nix     |   2 -
 pkgs/by-name/si/simutrans/package.nix         |   2 +-
 pkgs/by-name/su/sundtek/package.nix           |   2 -
 pkgs/by-name/te/termonad/package.nix          |   3 -
 pkgs/by-name/to/tor-browser/package.nix       |   2 -
 .../va/vapoursynth/plugin-interface.nix       |   2 +-
 pkgs/by-name/we/wechat-uos/package.nix        |   2 +-
 pkgs/by-name/xd/xdg-utils/package.nix         |   2 +-
 pkgs/by-name/xm/xmage/package.nix             |   2 -
 .../gnome/gdk-pixbuf-cache-builder.nix        |  30 +-
 .../nixos/gsettings-overrides/default.nix     |   2 +-
 pkgs/desktops/mate/caja/with-extensions.nix   |   2 -
 .../mate/mate-gsettings-overrides/default.nix |   2 +-
 .../desktops/mate/mate-panel/with-applets.nix |   2 -
 .../pantheon/apps/switchboard/wrapper.nix     |   2 -
 .../elementary-gsettings-schemas/default.nix  |   2 +-
 .../pantheon/desktop/wingpanel/wrapper.nix    |   2 -
 .../compilers/llvm/common/bintools.nix        |   2 +-
 pkgs/development/compilers/mozart/binary.nix  |   2 -
 .../compilers/rust/clippy-wrapper.nix         |   2 +-
 .../compilers/swift/swiftpm2nix/default.nix   |   2 -
 .../haskell-modules/generic-stack-builder.nix |   2 -
 pkgs/development/haskell-modules/hoogle.nix   |   1 -
 .../haskell-modules/make-package-set.nix      |   2 +-
 .../haskell-modules/with-packages-wrapper.nix |   2 +-
 .../interpreters/python/editable.nix          |   2 +-
 .../libraries/dbus/make-dbus-conf.nix         |   1 -
 .../libraries/fontconfig/make-fonts-cache.nix |   2 +-
 pkgs/development/misc/msp430/newlib.nix       |   2 -
 .../androidenv/compose-android-packages.nix   |   2 +-
 .../androidenv/deploy-androidpackages.nix     |   1 -
 .../python-modules/unicodeit/default.nix      |   2 +-
 pkgs/development/r-modules/wrapper-radian.nix |   1 -
 .../development/r-modules/wrapper-rstudio.nix |   1 -
 pkgs/development/r-modules/wrapper.nix        |   1 -
 .../rocm-modules/6/miopen/default.nix         |  10 +-
 .../development/tools/misc/chruby/default.nix |   2 +-
 pkgs/development/web/grails/default.nix       |   2 -
 .../dwarf-therapist/wrapper.nix               |   1 -
 pkgs/games/dwarf-fortress/wrapper/default.nix |   2 +-
 pkgs/games/minecraft-servers/derivation.nix   |   2 -
 pkgs/games/papermc/derivation.nix             |   1 -
 pkgs/games/quake3/content/arena.nix           |   2 -
 pkgs/games/quake3/content/demo.nix            |   2 -
 pkgs/games/quake3/content/hires.nix           |   2 -
 pkgs/games/quake3/content/pointrelease.nix    |   2 -
 pkgs/pkgs-lib/formats.nix                     |  18 +-
 pkgs/pkgs-lib/formats/hocon/default.nix       |   1 -
 .../formats/java-properties/default.nix       |   1 -
 pkgs/pkgs-lib/formats/libconfig/default.nix   |   1 -
 pkgs/servers/dns/knot-resolver/default.nix    |   2 +-
 pkgs/stdenv/adapters.nix                      |   1 -
 pkgs/test/cc-wrapper/hardening.nix            |   2 +-
 .../graphics/diagrams-builder/default.nix     |   2 -
 pkgs/tools/nix/info/default.nix               |   2 -
 .../nix-prefetch-scripts/default.nix          |   2 -
 pkgs/top-level/unixtools.nix                  |   2 +-
 206 files changed, 635 insertions(+), 883 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 75bd768ce63b..810fd838fb60 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -74,7 +74,6 @@ rec {
     if unit.enable then
       pkgs.runCommand "unit-${mkPathSafeName name}"
         {
-          preferLocalBuild = true;
           # unit.text can be null. But variables that are null listed in
           # passAsFile are ignored by nix, resulting in no file being created,
           # making the mv operation fail.
@@ -87,15 +86,11 @@ rec {
           mv "$textPath" "$out/$name"
         ''
     else
-      pkgs.runCommand "unit-${mkPathSafeName name}-disabled"
-        {
-          preferLocalBuild = true;
-        }
-        ''
-          name=${shellEscape name}
-          mkdir -p "$out/$(dirname "$name")"
-          ln -s /dev/null "$out/$name"
-        '';
+      pkgs.runCommand "unit-${mkPathSafeName name}-disabled" { } ''
+        name=${shellEscape name}
+        mkdir -p "$out/$(dirname "$name")"
+        ln -s /dev/null "$out/$name"
+      '';
 
   boolValues = [
     true
@@ -376,165 +371,161 @@ rec {
         }
         .${type};
     in
-    pkgs.runCommand "${type}-units"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p $out
-
-        # Copy the upstream systemd units we're interested in.
-        for i in ${toString upstreamUnits}; do
-          fn=${package}/example/systemd/${typeDir}/$i
-          if ! [ -e $fn ]; then echo "missing $fn"; false; fi
-          if [ -L $fn ]; then
-            target="$(readlink "$fn")"
-            if [ ''${target:0:3} = ../ ]; then
-              ln -s "$(readlink -f "$fn")" $out/
-            else
-              cp -pd $fn $out/
-            fi
+    pkgs.runCommand "${type}-units" { } ''
+      mkdir -p $out
+
+      # Copy the upstream systemd units we're interested in.
+      for i in ${toString upstreamUnits}; do
+        fn=${package}/example/systemd/${typeDir}/$i
+        if ! [ -e $fn ]; then echo "missing $fn"; false; fi
+        if [ -L $fn ]; then
+          target="$(readlink "$fn")"
+          if [ ''${target:0:3} = ../ ]; then
+            ln -s "$(readlink -f "$fn")" $out/
           else
-            ln -s $fn $out/
+            cp -pd $fn $out/
           fi
+        else
+          ln -s $fn $out/
+        fi
+      done
+
+      # Copy .wants links, but only those that point to units that
+      # we're interested in.
+      for i in ${toString upstreamWants}; do
+        fn=${package}/example/systemd/${typeDir}/$i
+        if ! [ -e $fn ]; then echo "missing $fn"; false; fi
+        x=$out/$(basename $fn)
+        mkdir $x
+        for i in $fn/*; do
+          y=$x/$(basename $i)
+          cp -pd $i $y
+          if ! [ -e $y ]; then rm $y; fi
         done
-
-        # Copy .wants links, but only those that point to units that
-        # we're interested in.
-        for i in ${toString upstreamWants}; do
-          fn=${package}/example/systemd/${typeDir}/$i
-          if ! [ -e $fn ]; then echo "missing $fn"; false; fi
-          x=$out/$(basename $fn)
-          mkdir $x
-          for i in $fn/*; do
-            y=$x/$(basename $i)
-            cp -pd $i $y
-            if ! [ -e $y ]; then rm $y; fi
-          done
-        done
-
-        # Symlink all units provided listed in systemd.packages.
-        packages="${toString packages}"
-
-        # Filter duplicate directories
-        declare -A unique_packages
-        for k in $packages ; do unique_packages[$k]=1 ; done
-
-        for i in ''${!unique_packages[@]}; do
-          for fn in $i/etc/systemd/${typeDir}/* $i/lib/systemd/${typeDir}/*; do
-            if ! [[ "$fn" =~ .wants$ ]]; then
-              if [[ -d "$fn" ]]; then
-                targetDir="$out/$(basename "$fn")"
-                mkdir -p "$targetDir"
-                ${lndir} "$fn" "$targetDir"
-              else
-                ln -s $fn $out/
-              fi
-            fi
-          done
-        done
-
-        # Symlink units defined by systemd.units where override strategy
-        # shall be automatically detected. If these are also provided by
-        # systemd or systemd.packages, then add them as
-        # <unit-name>.d/overrides.conf, which makes them extend the
-        # upstream unit.
-        for i in ${
-          toString (
-            mapAttrsToList (n: v: v.unit) (
-              filterAttrs (
-                n: v: (attrByPath [ "overrideStrategy" ] "asDropinIfExists" v) == "asDropinIfExists"
-              ) units
-            )
-          )
-        }; do
-          fn=$(basename $i/*)
-          if [ -e $out/$fn ]; then
-            if [ "$(readlink -f $i/$fn)" = /dev/null ]; then
-              ln -sfn /dev/null $out/$fn
+      done
+
+      # Symlink all units provided listed in systemd.packages.
+      packages="${toString packages}"
+
+      # Filter duplicate directories
+      declare -A unique_packages
+      for k in $packages ; do unique_packages[$k]=1 ; done
+
+      for i in ''${!unique_packages[@]}; do
+        for fn in $i/etc/systemd/${typeDir}/* $i/lib/systemd/${typeDir}/*; do
+          if ! [[ "$fn" =~ .wants$ ]]; then
+            if [[ -d "$fn" ]]; then
+              targetDir="$out/$(basename "$fn")"
+              mkdir -p "$targetDir"
+              ${lndir} "$fn" "$targetDir"
             else
-              ${
-                if allowCollisions then
-                  ''
-                    mkdir -p $out/$fn.d
-                    ln -s $i/$fn $out/$fn.d/overrides.conf
-                  ''
-                else
-                  ''
-                    echo "Found multiple derivations configuring $fn!"
-                    exit 1
-                  ''
-              }
+              ln -s $fn $out/
             fi
-         else
-            ln -fs $i/$fn $out/
           fi
         done
-
-        # Symlink units defined by systemd.units which shall be
-        # treated as drop-in file.
-        for i in ${
-          toString (
-            mapAttrsToList (n: v: v.unit) (
-              filterAttrs (n: v: v ? overrideStrategy && v.overrideStrategy == "asDropin") units
-            )
+      done
+
+      # Symlink units defined by systemd.units where override strategy
+      # shall be automatically detected. If these are also provided by
+      # systemd or systemd.packages, then add them as
+      # <unit-name>.d/overrides.conf, which makes them extend the
+      # upstream unit.
+      for i in ${
+        toString (
+          mapAttrsToList (n: v: v.unit) (
+            filterAttrs (
+              n: v: (attrByPath [ "overrideStrategy" ] "asDropinIfExists" v) == "asDropinIfExists"
+            ) units
           )
-        }; do
-          fn=$(basename $i/*)
-          mkdir -p $out/$fn.d
-          ln -s $i/$fn $out/$fn.d/overrides.conf
-        done
-
-        # Create service aliases from aliases option.
-        ${concatStrings (
-          mapAttrsToList (
-            name: unit:
-            concatMapStrings (name2: ''
-              ln -sfn '${name}' $out/'${name2}'
-            '') (unit.aliases or [ ])
-          ) units
-        )}
-
-        # Create .wants, .upholds and .requires symlinks from the wantedBy, upheldBy and
-        # requiredBy options.
-        ${concatStrings (
-          mapAttrsToList (
-            name: unit:
-            concatMapStrings (name2: ''
-              mkdir -p $out/'${name2}.wants'
-              ln -sfn '../${name}' $out/'${name2}.wants'/
-            '') (unit.wantedBy or [ ])
-          ) units
-        )}
-
-        ${concatStrings (
-          mapAttrsToList (
-            name: unit:
-            concatMapStrings (name2: ''
-              mkdir -p $out/'${name2}.upholds'
-              ln -sfn '../${name}' $out/'${name2}.upholds'/
-            '') (unit.upheldBy or [ ])
-          ) units
-        )}
-
-        ${concatStrings (
-          mapAttrsToList (
-            name: unit:
-            concatMapStrings (name2: ''
-              mkdir -p $out/'${name2}.requires'
-              ln -sfn '../${name}' $out/'${name2}.requires'/
-            '') (unit.requiredBy or [ ])
-          ) units
-        )}
-
-        ${optionalString (type == "system") ''
-          # Stupid misc. symlinks.
-          ln -s ${cfg.defaultUnit} $out/default.target
-          ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
-
-          ln -s ../remote-fs.target $out/multi-user.target.wants/
-        ''}
-      ''; # */
+        )
+      }; do
+        fn=$(basename $i/*)
+        if [ -e $out/$fn ]; then
+          if [ "$(readlink -f $i/$fn)" = /dev/null ]; then
+            ln -sfn /dev/null $out/$fn
+          else
+            ${
+              if allowCollisions then
+                ''
+                  mkdir -p $out/$fn.d
+                  ln -s $i/$fn $out/$fn.d/overrides.conf
+                ''
+              else
+                ''
+                  echo "Found multiple derivations configuring $fn!"
+                  exit 1
+                ''
+            }
+          fi
+       else
+          ln -fs $i/$fn $out/
+        fi
+      done
+
+      # Symlink units defined by systemd.units which shall be
+      # treated as drop-in file.
+      for i in ${
+        toString (
+          mapAttrsToList (n: v: v.unit) (
+            filterAttrs (n: v: v ? overrideStrategy && v.overrideStrategy == "asDropin") units
+          )
+        )
+      }; do
+        fn=$(basename $i/*)
+        mkdir -p $out/$fn.d
+        ln -s $i/$fn $out/$fn.d/overrides.conf
+      done
+
+      # Create service aliases from aliases option.
+      ${concatStrings (
+        mapAttrsToList (
+          name: unit:
+          concatMapStrings (name2: ''
+            ln -sfn '${name}' $out/'${name2}'
+          '') (unit.aliases or [ ])
+        ) units
+      )}
+
+      # Create .wants, .upholds and .requires symlinks from the wantedBy, upheldBy and
+      # requiredBy options.
+      ${concatStrings (
+        mapAttrsToList (
+          name: unit:
+          concatMapStrings (name2: ''
+            mkdir -p $out/'${name2}.wants'
+            ln -sfn '../${name}' $out/'${name2}.wants'/
+          '') (unit.wantedBy or [ ])
+        ) units
+      )}
+
+      ${concatStrings (
+        mapAttrsToList (
+          name: unit:
+          concatMapStrings (name2: ''
+            mkdir -p $out/'${name2}.upholds'
+            ln -sfn '../${name}' $out/'${name2}.upholds'/
+          '') (unit.upheldBy or [ ])
+        ) units
+      )}
+
+      ${concatStrings (
+        mapAttrsToList (
+          name: unit:
+          concatMapStrings (name2: ''
+            mkdir -p $out/'${name2}.requires'
+            ln -sfn '../${name}' $out/'${name2}.requires'/
+          '') (unit.requiredBy or [ ])
+        ) units
+      )}
+
+      ${optionalString (type == "system") ''
+        # Stupid misc. symlinks.
+        ln -s ${cfg.defaultUnit} $out/default.target
+        ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
+
+        ln -s ../remote-fs.target $out/multi-user.target.wants/
+      ''}
+    ''; # */
 
   makeJobScript =
     {
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 9eb7f8b7e3e8..f6a6363cd9b9 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -53,7 +53,7 @@ let
         ++ lib.optionals (!config.skipTypeCheck) [ hostPkgs.mypy ];
         buildInputs = [ testDriver ];
         testScript = config.testScriptString;
-        preferLocalBuild = true;
+
         passthru = config.passthru;
         meta = config.meta // {
           mainProgram = "nixos-test-driver";
diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 828a0499b617..37873da08c53 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -16,7 +16,7 @@ let
       {
         nativeBuildInputs = [ pkgs.buildPackages.kbd ];
         LOADKEYS_KEYMAP_PATH = "${consoleEnv pkgs.kbd}/share/keymaps/**";
-        preferLocalBuild = true;
+
       }
       ''
         loadkeys -b ${lib.optionalString isUnicode "-u"} "${cfg.keyMap}" > $out
@@ -141,7 +141,7 @@ in
       console.keyMap =
         with config.services.xserver;
         lib.mkIf cfg.useXkbConfig (
-          pkgs.runCommand "xkb-console-keymap" { preferLocalBuild = true; } ''
+          pkgs.runCommand "xkb-console-keymap" { } ''
             '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
               ${
                 lib.optionalString (
diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 419de1a89fa8..1187566eb3dc 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -182,74 +182,69 @@ let
   '';
 
   # fontconfig configuration package
-  confPkg =
-    pkgs.runCommand "fontconfig-conf"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        dst=$out/etc/fonts/conf.d
-        mkdir -p $dst
-
-        # fonts.conf
-        ln -s ${pkg.out}/etc/fonts/fonts.conf \
-              $dst/../fonts.conf
-        # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
-        mkdir -p $out/etc/fonts/2.11
-        ln -s /etc/fonts/fonts.conf \
-              $out/etc/fonts/2.11/fonts.conf
-
-        # fontconfig default config files
-        ln -s ${pkg.out}/etc/fonts/conf.d/*.conf \
-              $dst/
+  confPkg = pkgs.runCommand "fontconfig-conf" { } ''
+    dst=$out/etc/fonts/conf.d
+    mkdir -p $dst
+
+    # fonts.conf
+    ln -s ${pkg.out}/etc/fonts/fonts.conf \
+          $dst/../fonts.conf
+    # TODO: remove this legacy symlink once people stop using packages built before #95358 was merged
+    mkdir -p $out/etc/fonts/2.11
+    ln -s /etc/fonts/fonts.conf \
+          $out/etc/fonts/2.11/fonts.conf
+
+    # fontconfig default config files
+    ln -s ${pkg.out}/etc/fonts/conf.d/*.conf \
+          $dst/
 
-        ${lib.optionalString (!cfg.antialias) (
-          replaceDefaultConfig "10-yes-antialias.conf" "10-no-antialias.conf"
-        )}
+    ${lib.optionalString (!cfg.antialias) (
+      replaceDefaultConfig "10-yes-antialias.conf" "10-no-antialias.conf"
+    )}
 
-        ${lib.optionalString (cfg.hinting.style != "slight") (
-          replaceDefaultConfig "10-hinting-slight.conf" "10-hinting-${cfg.hinting.style}.conf"
-        )}
+    ${lib.optionalString (cfg.hinting.style != "slight") (
+      replaceDefaultConfig "10-hinting-slight.conf" "10-hinting-${cfg.hinting.style}.conf"
+    )}
 
-        ${lib.optionalString (cfg.subpixel.rgba != "none") (
-          replaceDefaultConfig "10-sub-pixel-none.conf" "10-sub-pixel-${cfg.subpixel.rgba}.conf"
-        )}
+    ${lib.optionalString (cfg.subpixel.rgba != "none") (
+      replaceDefaultConfig "10-sub-pixel-none.conf" "10-sub-pixel-${cfg.subpixel.rgba}.conf"
+    )}
 
-        ${lib.optionalString (cfg.subpixel.lcdfilter != "default") (
-          replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.lcdfilter}.conf"
-        )}
+    ${lib.optionalString (cfg.subpixel.lcdfilter != "default") (
+      replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.lcdfilter}.conf"
+    )}
 
-        ${lib.optionalString cfg.allowBitmaps ''
-          rm -f $dst/70-no-bitmaps-except-emoji.conf
-        ''}
+    ${lib.optionalString cfg.allowBitmaps ''
+      rm -f $dst/70-no-bitmaps-except-emoji.conf
+    ''}
 
-        # 00-nixos-cache.conf
-        ln -s ${cacheConf}  $dst/00-nixos-cache.conf
+    # 00-nixos-cache.conf
+    ln -s ${cacheConf}  $dst/00-nixos-cache.conf
 
-        # 10-nixos-rendering.conf
-        ln -s ${renderConf}       $dst/10-nixos-rendering.conf
+    # 10-nixos-rendering.conf
+    ln -s ${renderConf}       $dst/10-nixos-rendering.conf
 
-        # 50-user.conf
-        ${lib.optionalString (!cfg.includeUserConf) ''
-          rm $dst/50-user.conf
-        ''}
+    # 50-user.conf
+    ${lib.optionalString (!cfg.includeUserConf) ''
+      rm $dst/50-user.conf
+    ''}
 
-        # local.conf (indirect priority 51)
-        ${lib.optionalString (cfg.localConf != "") ''
-          ln -s ${localConf}        $dst/../local.conf
-        ''}
+    # local.conf (indirect priority 51)
+    ${lib.optionalString (cfg.localConf != "") ''
+      ln -s ${localConf}        $dst/../local.conf
+    ''}
 
-        # 52-nixos-default-fonts.conf
-        ln -s ${defaultFontsConf} $dst/52-nixos-default-fonts.conf
+    # 52-nixos-default-fonts.conf
+    ln -s ${defaultFontsConf} $dst/52-nixos-default-fonts.conf
 
-        # 53-no-bitmaps.conf
-        ln -s ${rejectBitmaps} $dst/53-no-bitmaps.conf
+    # 53-no-bitmaps.conf
+    ln -s ${rejectBitmaps} $dst/53-no-bitmaps.conf
 
-        ${lib.optionalString (!cfg.allowType1) ''
-          # 53-nixos-reject-type1.conf
-          ln -s ${rejectType1} $dst/53-nixos-reject-type1.conf
-        ''}
-      '';
+    ${lib.optionalString (!cfg.allowType1) ''
+      # 53-nixos-reject-type1.conf
+      ln -s ${rejectType1} $dst/53-nixos-reject-type1.conf
+    ''}
+  '';
 
   # Package with configuration files
   # this merge all the packages in the fonts.fontconfig.confPackages list
diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index c0ca9d1b537a..cbcdf3be6a28 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -16,7 +16,7 @@ let
     }:
     runCommand "X11-fonts"
       {
-        preferLocalBuild = true;
+
         nativeBuildInputs = [
           gzip
           xorg.mkfontscale
diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index ca10e573fc0d..271094556be7 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -77,7 +77,7 @@ let
   mallocLib =
     pkgs.runCommand "malloc-provider-${cfg.provider}"
       rec {
-        preferLocalBuild = true;
+
         origLibPath = providerConf.libPath;
         libName = baseNameOf origLibPath;
       }
diff --git a/nixos/modules/hardware/video/uvcvideo/uvcdynctrl-udev-rules.nix b/nixos/modules/hardware/video/uvcvideo/uvcdynctrl-udev-rules.nix
index c1f1c3e15a04..f9f8dba5d6f4 100644
--- a/nixos/modules/hardware/video/uvcvideo/uvcdynctrl-udev-rules.nix
+++ b/nixos/modules/hardware/video/uvcvideo/uvcdynctrl-udev-rules.nix
@@ -32,7 +32,7 @@ runCommand "uvcdynctrl-udev-rules-${version}"
     ];
     dontPatchELF = true;
     dontStrip = true;
-    preferLocalBuild = true;
+
   }
   ''
     mkdir -p "$out/lib/udev"
diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index d2ad22c5c456..ce69b745a646 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -19,7 +19,7 @@ let
   gtk2_cache =
     pkgs.runCommand "gtk2-immodule.cache"
       {
-        preferLocalBuild = true;
+
         buildInputs = [
           cfg.package
         ];
@@ -32,7 +32,7 @@ let
   gtk3_cache =
     pkgs.runCommand "gtk3-immodule.cache"
       {
-        preferLocalBuild = true;
+
         buildInputs = [
           cfg.package
         ];
diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index e5fa5db420be..217aae50e296 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -21,21 +21,19 @@ let
   # CD.  These are installed into the "nixos" channel of the root
   # user, as expected by nixos-rebuild/nixos-install. FIXME: merge
   # with make-channel.nix.
-  channelSources =
-    pkgs.runCommand "nixos-${config.system.nixos.version}" { preferLocalBuild = true; }
-      ''
-        mkdir -p $out
-        cp -prd ${nixpkgs.outPath} $out/nixos
-        chmod -R u+w $out/nixos
-        if [ ! -e $out/nixos/nixpkgs ]; then
-          ln -s . $out/nixos/nixpkgs
-        fi
-        ${lib.optionalString (config.system.nixos.revision != null) ''
-          echo -n ${config.system.nixos.revision} > $out/nixos/.git-revision
-        ''}
-        echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
-        echo ${config.system.nixos.versionSuffix} | sed -e s/pre// > $out/nixos/svn-revision
-      '';
+  channelSources = pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
+    mkdir -p $out
+    cp -prd ${nixpkgs.outPath} $out/nixos
+    chmod -R u+w $out/nixos
+    if [ ! -e $out/nixos/nixpkgs ]; then
+      ln -s . $out/nixos/nixpkgs
+    fi
+    ${lib.optionalString (config.system.nixos.revision != null) ''
+      echo -n ${config.system.nixos.revision} > $out/nixos/.git-revision
+    ''}
+    echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
+    echo ${config.system.nixos.versionSuffix} | sed -e s/pre// > $out/nixos/svn-revision
+  '';
 in
 
 {
diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 50ae6d790789..bc971fd9ad6c 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -82,7 +82,7 @@ in
           pkgs.runCommand "man-cache"
             {
               nativeBuildInputs = [ buildPackage ];
-              preferLocalBuild = true;
+
             }
             ''
               echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index ae6a48c962b1..0a2b787ccf82 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -11,7 +11,7 @@ let
   wrappedBins =
     pkgs.runCommand "firejail-wrapped-binaries"
       {
-        preferLocalBuild = true;
+
         # take precedence over non-firejailed versions
         meta.priority = -1;
       }
diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 419cd7c1e584..9fc68f267209 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -265,7 +265,7 @@ in
                 mkdir -p $out
                 cp * $out/
               '';
-              preferLocalBuild = true;
+
             };
             generateCompletions =
               package:
diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index b470783126e7..9abde168aed7 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -287,7 +287,7 @@ in
               # "root" is allowed to do anything.
               permit nopass keepenv root
             '';
-            preferLocalBuild = true;
+
           }
           # Make sure that the doas.conf file is syntactically valid.
           "${pkgs.buildPackages.doas}/bin/doas -C $src && cp $src $out";
diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 50e50e77b851..1d492457c763 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -326,7 +326,7 @@ in
     environment.etc.sudoers = {
       source = pkgs.runCommand "sudoers" {
         src = pkgs.writeText "sudoers-in" cfg.configFile;
-        preferLocalBuild = true;
+
       } "${pkgs.buildPackages.sudo-rs}/bin/visudo -f $src -c && cp $src $out";
       mode = "0440";
     };
diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 150dd963d106..c566fa500473 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -328,7 +328,7 @@ in
         pkgs.runCommand "sudoers"
           {
             src = pkgs.writeText "sudoers-in" cfg.configFile;
-            preferLocalBuild = true;
+
           }
           # Make sure that the sudoers file is syntactically valid.
           # (currently disabled - NIXOS-66)
diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 8798047a6d06..694285bdc8b3 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -346,33 +346,29 @@ in
 
     ###### wrappers consistency checks
     system.checks = lib.singleton (
-      pkgs.runCommand "ensure-all-wrappers-paths-exist"
-        {
-          preferLocalBuild = true;
-        }
-        ''
-          # make sure we produce output
-          mkdir -p $out
-
-          echo -n "Checking that Nix store paths of all wrapped programs exist... "
-
-          declare -A wrappers
-          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "wrappers['${n}']='${v.source}'") wrappers)}
-
-          for name in "''${!wrappers[@]}"; do
-            path="''${wrappers[$name]}"
-            if [[ "$path" =~ /nix/store ]] && [ ! -e "$path" ]; then
-              test -t 1 && echo -ne '\033[1;31m'
-              echo "FAIL"
-              echo "The path $path does not exist!"
-              echo 'Please, check the value of `security.wrappers."'$name'".source`.'
-              test -t 1 && echo -ne '\033[0m'
-              exit 1
-            fi
-          done
-
-          echo "OK"
-        ''
+      pkgs.runCommand "ensure-all-wrappers-paths-exist" { } ''
+        # make sure we produce output
+        mkdir -p $out
+
+        echo -n "Checking that Nix store paths of all wrapped programs exist... "
+
+        declare -A wrappers
+        ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "wrappers['${n}']='${v.source}'") wrappers)}
+
+        for name in "''${!wrappers[@]}"; do
+          path="''${wrappers[$name]}"
+          if [[ "$path" =~ /nix/store ]] && [ ! -e "$path" ]; then
+            test -t 1 && echo -ne '\033[1;31m'
+            echo "FAIL"
+            echo "The path $path does not exist!"
+            echo 'Please, check the value of `security.wrappers."'$name'".source`.'
+            test -t 1 && echo -ne '\033[0m'
+            exit 1
+          fi
+        done
+
+        echo "OK"
+      ''
     );
   };
 }
diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index f4c868ed6a2f..4c1b965b7480 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -15,14 +15,10 @@ let
         ln --symbolic ${pkgs.writeShellApplication { inherit name text; }}/bin/${name} $out/${name}
       '';
     in
-    pkgs.runCommand "buildkite-agent-hooks"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir $out
-        ${lib.concatStringsSep "\n" (lib.mapAttrsToList mkHookEntry hooks)}
-      '';
+    pkgs.runCommand "buildkite-agent-hooks" { } ''
+      mkdir $out
+      ${lib.concatStringsSep "\n" (lib.mapAttrsToList mkHookEntry hooks)}
+    '';
 
   buildkiteOptions =
     {
diff --git a/nixos/modules/services/databases/hbase-standalone.nix b/nixos/modules/services/databases/hbase-standalone.nix
index 57d5e0536bcd..7401b77defe1 100644
--- a/nixos/modules/services/databases/hbase-standalone.nix
+++ b/nixos/modules/services/databases/hbase-standalone.nix
@@ -26,7 +26,7 @@ let
           </configuration>
   '';
 
-  configDir = pkgs.runCommand "hbase-config-dir" { preferLocalBuild = true; } ''
+  configDir = pkgs.runCommand "hbase-config-dir" { } ''
     mkdir -p $out
     cp ${cfg.package}/conf/* $out/
     rm $out/hbase-site.xml
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 917d5d287bdf..ace25f328121 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -8,33 +8,27 @@
 let
   cfg = config.services.displayManager;
 
-  installedSessions =
-    pkgs.runCommand "desktops"
-      {
-        # trivial derivation
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p "$out/share/"{xsessions,wayland-sessions}
+  installedSessions = pkgs.runCommand "desktops" { } ''
+    mkdir -p "$out/share/"{xsessions,wayland-sessions}
 
-        ${lib.concatMapStrings (pkg: ''
-          for n in ${lib.concatStringsSep " " pkg.providedSessions}; do
-            if ! test -f ${pkg}/share/wayland-sessions/$n.desktop -o \
-                      -f ${pkg}/share/xsessions/$n.desktop; then
-              echo "Couldn't find provided session name, $n.desktop, in session package ${pkg.name}:"
-              echo "  ${pkg}"
-              return 1
-            fi
-          done
+    ${lib.concatMapStrings (pkg: ''
+      for n in ${lib.concatStringsSep " " pkg.providedSessions}; do
+        if ! test -f ${pkg}/share/wayland-sessions/$n.desktop -o \
+                  -f ${pkg}/share/xsessions/$n.desktop; then
+          echo "Couldn't find provided session name, $n.desktop, in session package ${pkg.name}:"
+          echo "  ${pkg}"
+          return 1
+        fi
+      done
 
-          if test -d ${pkg}/share/xsessions; then
-            ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/xsessions $out/share/xsessions
-          fi
-          if test -d ${pkg}/share/wayland-sessions; then
-            ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/wayland-sessions $out/share/wayland-sessions
-          fi
-        '') cfg.sessionPackages}
-      '';
+      if test -d ${pkg}/share/xsessions; then
+        ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/xsessions $out/share/xsessions
+      fi
+      if test -d ${pkg}/share/wayland-sessions; then
+        ${pkgs.buildPackages.xorg.lndir}/bin/lndir ${pkg}/share/wayland-sessions $out/share/wayland-sessions
+      fi
+    '') cfg.sessionPackages}
+  '';
 in
 {
   options = {
diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index d04261df013a..dd3c7a2e7d45 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -250,22 +250,17 @@ in
 
         preStart =
           let
-            createBotsScript =
-              pkgs.runCommand "ASF-bots"
-                {
-                  preferLocalBuild = true;
-                }
-                ''
-                  mkdir -p $out
-                  # clean potential removed bots
-                  rm -rf $out/*.json
-                  for i in ${
-                    lib.concatStringsSep " " (map (x: "${lib.getName x},${x}") (lib.mapAttrsToList mkBot cfg.bots))
-                  }; do IFS=",";
-                    set -- $i
-                    ln -fs $2 $out/$1
-                  done
-                '';
+            createBotsScript = pkgs.runCommand "ASF-bots" { } ''
+              mkdir -p $out
+              # clean potential removed bots
+              rm -rf $out/*.json
+              for i in ${
+                lib.concatStringsSep " " (map (x: "${lib.getName x},${x}") (lib.mapAttrsToList mkBot cfg.bots))
+              }; do IFS=",";
+                set -- $i
+                ln -fs $2 $out/$1
+              done
+            '';
             replaceSecretBin = "${pkgs.replace-secret}/bin/replace-secret";
           in
           ''
diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 0f0b1c141062..ad3afcde6107 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -24,7 +24,7 @@ let
     };
   };
 
-  acpiConfDir = pkgs.runCommand "acpi-events" { preferLocalBuild = true; } ''
+  acpiConfDir = pkgs.runCommand "acpi-events" { } ''
     mkdir -p $out
     ${
       # Generate a configuration file for each event. (You can't have
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 0037595f4322..4d12b1512415 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -52,7 +52,7 @@ let
     }:
     pkgs.runCommand name
       {
-        preferLocalBuild = true;
+
         packages = lib.unique (map toString udevPackages);
 
         nativeBuildInputs = [
@@ -169,7 +169,7 @@ let
   hwdbBin =
     pkgs.runCommand "hwdb.bin"
       {
-        preferLocalBuild = true;
+
         packages = lib.unique (map toString ([ udev ] ++ cfg.packages));
       }
       ''
diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
index e7fb18cc5a35..93938eb80775 100644
--- a/nixos/modules/services/logging/awstats.nix
+++ b/nixos/modules/services/logging/awstats.nix
@@ -151,7 +151,7 @@ in
     environment.etc = lib.mapAttrs' (
       name: opts:
       lib.nameValuePair "awstats/awstats.${name}.conf" {
-        source = pkgs.runCommand "awstats.${name}.conf" { preferLocalBuild = true; } (
+        source = pkgs.runCommand "awstats.${name}.conf" { } (
           ''
             sed \
           ''
diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
index 94242cc0f43c..2e6f70fdb11a 100644
--- a/nixos/modules/services/logging/journalwatch.nix
+++ b/nixos/modules/services/logging/journalwatch.nix
@@ -45,16 +45,11 @@ let
   # can't use joinSymlinks directly, because when we point $XDG_CONFIG_HOME
   # to the /nix/store path, we still need the subdirectory "journalwatch" inside that
   # to match journalwatch's expectations
-  journalwatchConfigDir =
-    pkgs.runCommand "journalwatch-config"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p $out/journalwatch
-        ln -sf ${journalwatchConfig} $out/journalwatch/config
-        ln -sf ${journalwatchPatterns} $out/journalwatch/patterns
-      '';
+  journalwatchConfigDir = pkgs.runCommand "journalwatch-config" { } ''
+    mkdir -p $out/journalwatch
+    ln -sf ${journalwatchConfig} $out/journalwatch/config
+    ln -sf ${journalwatchPatterns} $out/journalwatch/patterns
+  '';
 
 in
 {
diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
index 81b8ccb3f15f..9caa2804396a 100644
--- a/nixos/modules/services/logging/logcheck.nix
+++ b/nixos/modules/services/logging/logcheck.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.logcheck;
 
-  defaultRules = pkgs.runCommand "logcheck-default-rules" { preferLocalBuild = true; } ''
+  defaultRules = pkgs.runCommand "logcheck-default-rules" { } ''
     cp -prd ${pkgs.logcheck}/etc/logcheck $out
     chmod u+w $out
     rm -r $out/logcheck.*
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 1bf3e6f81eaa..58740657ecbb 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -32,7 +32,7 @@ let
       {
         inherit logstashJvmOptionsFile;
         inherit logstashSettingsYml;
-        preferLocalBuild = true;
+
       }
       ''
         mkdir -p $out
diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
index ba5226351a57..93f8b566d886 100644
--- a/nixos/modules/services/mail/opensmtpd.nix
+++ b/nixos/modules/services/mail/opensmtpd.nix
@@ -10,7 +10,7 @@ let
   conf = pkgs.writeText "smtpd.conf" cfg.serverConfiguration;
   args = lib.concatStringsSep " " cfg.extraServerArgs;
 
-  sendmail = pkgs.runCommand "opensmtpd-sendmail" { preferLocalBuild = true; } ''
+  sendmail = pkgs.runCommand "opensmtpd-sendmail" { } ''
     mkdir -p $out/bin
     ln -s ${cfg.package}/sbin/smtpctl $out/bin/sendmail
   '';
diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
index 1e842353e3fa..4bcea4697caa 100644
--- a/nixos/modules/services/matrix/appservice-irc.nix
+++ b/nixos/modules/services/matrix/appservice-irc.nix
@@ -20,7 +20,6 @@ let
           (pkgs.python3.withPackages (ps: [ ps.jsonschema ]))
           pkgs.remarshal
         ];
-        preferLocalBuild = true;
 
         config = builtins.toJSON cfg.settings;
         passAsFile = [ "config" ];
diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 38f16d99bb4b..553130bbbd3f 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -108,27 +108,22 @@ in
   config = lib.mkIf cfg.enable {
     environment = {
       systemPackages = [ cfg.package ];
-      etc."ananicy.d".source =
-        pkgs.runCommand "ananicyfiles"
-          {
-            preferLocalBuild = true;
-          }
-          ''
-            mkdir -p $out
-            # ananicy-cpp does not include rules or settings on purpose
-            if [[ -d "${cfg.rulesProvider}/etc/ananicy.d/00-default" ]]; then
-              cp -r ${cfg.rulesProvider}/etc/ananicy.d/* $out
-            else
-              cp -r ${cfg.rulesProvider}/* $out
-            fi
+      etc."ananicy.d".source = pkgs.runCommand "ananicyfiles" { } ''
+        mkdir -p $out
+        # ananicy-cpp does not include rules or settings on purpose
+        if [[ -d "${cfg.rulesProvider}/etc/ananicy.d/00-default" ]]; then
+          cp -r ${cfg.rulesProvider}/etc/ananicy.d/* $out
+        else
+          cp -r ${cfg.rulesProvider}/* $out
+        fi
 
-            # configured through .setings
-            rm -f $out/ananicy.conf
-            cp ${configFile} $out/ananicy.conf
-            ${lib.optionalString (cfg.extraRules != [ ]) "cp ${extraRules} $out/nixRules.rules"}
-            ${lib.optionalString (cfg.extraTypes != [ ]) "cp ${extraTypes} $out/nixTypes.types"}
-            ${lib.optionalString (cfg.extraCgroups != [ ]) "cp ${extraCgroups} $out/nixCgroups.cgroups"}
-          '';
+        # configured through .setings
+        rm -f $out/ananicy.conf
+        cp ${configFile} $out/ananicy.conf
+        ${lib.optionalString (cfg.extraRules != [ ]) "cp ${extraRules} $out/nixRules.rules"}
+        ${lib.optionalString (cfg.extraTypes != [ ]) "cp ${extraTypes} $out/nixTypes.types"}
+        ${lib.optionalString (cfg.extraCgroups != [ ]) "cp ${extraCgroups} $out/nixCgroups.cgroups"}
+      '';
     };
 
     # ananicy and ananicy-cpp have different default settings
diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
index 4fab5fc42062..f6e27d2cd919 100644
--- a/nixos/modules/services/misc/gitolite.nix
+++ b/nixos/modules/services/misc/gitolite.nix
@@ -124,7 +124,7 @@ in
   config = lib.mkIf cfg.enable (
     let
       manageGitoliteRc = cfg.extraGitoliteRc != "";
-      rcDir = pkgs.runCommand "gitolite-rc" { preferLocalBuild = true; } rcDirScript;
+      rcDir = pkgs.runCommand "gitolite-rc" { } rcDirScript;
       rcDirScript = ''
         mkdir "$out"
         export HOME=temp-home
diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 37b59003fdd4..558dca7352d7 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -173,7 +173,7 @@ in
         type = lib.types.package;
         internal = true;
         default = (json.generate "config.json" cfg.settings).overrideAttrs (previousAttrs: {
-          preferLocalBuild = true;
+
           # None of the usual phases are run here because runCommandWith uses buildCommand,
           # so just append to buildCommand what would usually be a checkPhase.
           buildCommand =
diff --git a/nixos/modules/services/misc/renovate.nix b/nixos/modules/services/misc/renovate.nix
index 4ecf440a7638..898ba2d7a3ba 100644
--- a/nixos/modules/services/misc/renovate.nix
+++ b/nixos/modules/services/misc/renovate.nix
@@ -26,7 +26,7 @@ let
           ];
           value = builtins.toJSON value;
           passAsFile = [ "value" ];
-          preferLocalBuild = true;
+
         }
         ''
           jq . "$valuePath"> $out
diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 8a860ba44142..ff3a3b3fa8ad 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -140,7 +140,7 @@ let
       format = "setuptools";
       name = "nixos-taskserver";
 
-      src = pkgs.runCommand "nixos-taskserver-src" { preferLocalBuild = true; } ''
+      src = pkgs.runCommand "nixos-taskserver-src" { } ''
         mkdir -p "$out"
         cat "${
           pkgs.replaceVars ./helper-tool.py {
diff --git a/nixos/modules/services/monitoring/apcupsd.nix b/nixos/modules/services/monitoring/apcupsd.nix
index bb031199af77..39b8de764f4b 100644
--- a/nixos/modules/services/monitoring/apcupsd.nix
+++ b/nixos/modules/services/monitoring/apcupsd.nix
@@ -52,7 +52,7 @@ let
     else
       "";
 
-  scriptDir = pkgs.runCommand "apcupsd-scriptdir" { preferLocalBuild = true; } (
+  scriptDir = pkgs.runCommand "apcupsd-scriptdir" { } (
     ''
       mkdir "$out"
       # Copy SCRIPTDIR from apcupsd package
@@ -75,7 +75,7 @@ let
   wrappedBinaries =
     pkgs.runCommand "apcupsd-wrapped-binaries"
       {
-        preferLocalBuild = true;
+
         nativeBuildInputs = [ pkgs.makeWrapper ];
       }
       ''
diff --git a/nixos/modules/services/monitoring/graphite.nix b/nixos/modules/services/monitoring/graphite.nix
index bc42740bda44..82b06ae5f92a 100644
--- a/nixos/modules/services/monitoring/graphite.nix
+++ b/nixos/modules/services/monitoring/graphite.nix
@@ -17,7 +17,7 @@ let
     pkgs.runCommand "graphite_local_settings"
       {
         inherit graphiteLocalSettings;
-        preferLocalBuild = true;
+
       }
       ''
         mkdir -p $out
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 86f33143d27b..f0a7e38af809 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -31,7 +31,7 @@ let
       {
         inherit (package) phpPackage;
         phpOptions = toKeyValue cfg.phpOptions;
-        preferLocalBuild = true;
+
         passAsFile = [ "phpOptions" ];
       }
       ''
diff --git a/nixos/modules/services/monitoring/nagios.nix b/nixos/modules/services/monitoring/nagios.nix
index 07134b58b90e..e1c7c9b91285 100644
--- a/nixos/modules/services/monitoring/nagios.nix
+++ b/nixos/modules/services/monitoring/nagios.nix
@@ -16,7 +16,7 @@ let
 
   nagiosObjectDefsDir = pkgs.runCommand "nagios-objects" {
     inherit nagiosObjectDefs;
-    preferLocalBuild = true;
+
   } "mkdir -p $out; ln -s $nagiosObjectDefs $out/";
 
   nagiosCfgFile =
@@ -41,7 +41,7 @@ let
       lines = lib.mapAttrsToList (key: value: "${key}=${value}") (default // cfg.extraConfig);
       content = lib.concatStringsSep "\n" lines;
       file = pkgs.writeText "nagios.cfg" content;
-      validated = pkgs.runCommand "nagios-checked.cfg" { preferLocalBuild = true; } ''
+      validated = pkgs.runCommand "nagios-checked.cfg" { } ''
         cp ${file} nagios.cfg
         # nagios checks the existence of /var/lib/nagios, but
         # it does not exist in the build sandbox, so we fake it
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6c53a3bb8315..9c14d24bc37b 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.netdata;
 
-  wrappedPlugins = pkgs.runCommand "wrapped-plugins" { preferLocalBuild = true; } ''
+  wrappedPlugins = pkgs.runCommand "wrapped-plugins" { } ''
     mkdir -p $out/libexec/netdata/plugins.d
     ln -s /run/wrappers/bin/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
     ln -s /run/wrappers/bin/cgroup-network $out/libexec/netdata/plugins.d/cgroup-network
diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 965ef9313b53..4e55791e6821 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -45,7 +45,7 @@ let
     if checkConfigEnabled then
       pkgs.runCommand "${name}-${replaceStrings [ " " ] [ "" ] what}-checked"
         {
-          preferLocalBuild = true;
+
           nativeBuildInputs = [ cfg.package.cli ];
         }
         ''
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
index c053fc5417c1..d2079c51388e 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
@@ -40,7 +40,7 @@ let
     file:
     pkgs.runCommand "checked-blackbox-exporter.conf"
       {
-        preferLocalBuild = true;
+
         nativeBuildInputs = [ pkgs.buildPackages.prometheus-blackbox-exporter ];
       }
       ''
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
index b65c73d2dec7..1edcbf503a55 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
@@ -36,7 +36,7 @@ let
     file:
     pkgs.runCommand "checked-snmp-exporter-config.yml"
       {
-        preferLocalBuild = true;
+
         nativeBuildInputs = [ pkgs.buildPackages.prometheus-snmp-exporter ];
       }
       ''
diff --git a/nixos/modules/services/monitoring/scollector.nix b/nixos/modules/services/monitoring/scollector.nix
index 9ebf852e4a77..55b35d75b6bd 100644
--- a/nixos/modules/services/monitoring/scollector.nix
+++ b/nixos/modules/services/monitoring/scollector.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.scollector;
 
-  collectors = pkgs.runCommand "collectors" { preferLocalBuild = true; } ''
+  collectors = pkgs.runCommand "collectors" { } ''
     mkdir -p $out
     ${lib.concatStringsSep "\n" (
       lib.mapAttrsToList (
diff --git a/nixos/modules/services/monitoring/uptime.nix b/nixos/modules/services/monitoring/uptime.nix
index c7c77d6a09e1..e7acb0947d52 100644
--- a/nixos/modules/services/monitoring/uptime.nix
+++ b/nixos/modules/services/monitoring/uptime.nix
@@ -19,7 +19,7 @@ let
   cfg = config.services.uptime;
   opt = options.services.uptime;
 
-  configDir = pkgs.runCommand "config" { preferLocalBuild = true; } (
+  configDir = pkgs.runCommand "config" { } (
     if cfg.configFile != null then
       ''
         mkdir $out
diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 15c59e8db81f..be7130d7ff48 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -30,7 +30,7 @@ let
     mkCellServDB cfg.cellName cfg.cellServDB
   );
 
-  afsConfig = pkgs.runCommand "afsconfig" { preferLocalBuild = true; } ''
+  afsConfig = pkgs.runCommand "afsconfig" { } ''
     mkdir -p $out
     echo ${cfg.cellName} > $out/ThisCell
     cat ${cellServDB} ${clientServDB} > $out/CellServDB
@@ -223,7 +223,7 @@ in
 
     environment.etc = {
       clientCellServDB = {
-        source = pkgs.runCommand "CellServDB" { preferLocalBuild = true; } ''
+        source = pkgs.runCommand "CellServDB" { } ''
           cat ${cellServDB} ${clientServDB} > $out
         '';
         target = "openafs/CellServDB";
diff --git a/nixos/modules/services/networking/dnscache.nix b/nixos/modules/services/networking/dnscache.nix
index f360aa86c7b8..52216d467b90 100644
--- a/nixos/modules/services/networking/dnscache.nix
+++ b/nixos/modules/services/networking/dnscache.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.dnscache;
 
-  dnscache-root = pkgs.runCommand "dnscache-root" { preferLocalBuild = true; } ''
+  dnscache-root = pkgs.runCommand "dnscache-root" { } ''
     mkdir -p $out/{servers,ip}
 
     ${lib.concatMapStrings (ip: ''
diff --git a/nixos/modules/services/networking/ferm.nix b/nixos/modules/services/networking/ferm.nix
index f107d5b1f304..04983cc8d694 100644
--- a/nixos/modules/services/networking/ferm.nix
+++ b/nixos/modules/services/networking/ferm.nix
@@ -10,7 +10,7 @@ let
   configFile = pkgs.stdenv.mkDerivation {
     name = "ferm.conf";
     text = cfg.config;
-    preferLocalBuild = true;
+
     buildCommand = ''
       echo -n "$text" > $out
       ${cfg.package}/bin/ferm --noexec $out
diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
index d08c08e6ec42..f706a9bdc56e 100644
--- a/nixos/modules/services/networking/hylafax/systemd.nix
+++ b/nixos/modules/services/networking/hylafax/systemd.nix
@@ -66,9 +66,8 @@ let
             "$out/config.${name}"
         '';
     in
-    pkgs.runCommand "hylafax-config-modems" {
-      preferLocalBuild = true;
-    } ''mkdir --parents "$out/" ${concatLines (mapModems mkLine)}'';
+    pkgs.runCommand "hylafax-config-modems" { }
+      ''mkdir --parents "$out/" ${concatLines (mapModems mkLine)}'';
 
   setupSpoolScript = pkgs.replaceVarsWith {
     name = "hylafax-setup-spool.sh";
diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
index 2f74081adc31..27716ad46ff1 100644
--- a/nixos/modules/services/networking/jool.nix
+++ b/nixos/modules/services/networking/jool.nix
@@ -290,7 +290,7 @@ in
       pkgs.runCommand "jool-validated"
         {
           nativeBuildInputs = [ jool-cli ];
-          preferLocalBuild = true;
+
         }
         (
           lib.concatStrings (lib.mapAttrsToList checkNat64 cfg.nat64 ++ lib.mapAttrsToList checkSiit cfg.siit)
diff --git a/nixos/modules/services/networking/ngircd.nix b/nixos/modules/services/networking/ngircd.nix
index 491a34699d2a..f0f3af7c0b59 100644
--- a/nixos/modules/services/networking/ngircd.nix
+++ b/nixos/modules/services/networking/ngircd.nix
@@ -15,8 +15,6 @@ let
 
     text = cfg.config;
 
-    preferLocalBuild = true;
-
     buildCommand = ''
       echo -n "$text" > $out
       ${cfg.package}/sbin/ngircd --config $out --configtest
diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index a8104c2e1b88..c2fd33feeecf 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -20,18 +20,13 @@ let
       }) cfg.plugins
     );
   };
-  plugins =
-    pkgs.runCommand "thelounge-plugins"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p $out/node_modules
-        echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
-        ${concatMapStringsSep "\n" (pkg: ''
-          ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
-        '') cfg.plugins}
-      '';
+  plugins = pkgs.runCommand "thelounge-plugins" { } ''
+    mkdir -p $out/node_modules
+    echo ${escapeShellArg (builtins.toJSON pluginManifest)} >> $out/package.json
+    ${concatMapStringsSep "\n" (pkg: ''
+      ln -s ${pkg}/lib/node_modules/${getName pkg} $out/node_modules/${getName pkg}
+    '') cfg.plugins}
+  '';
 in
 {
   imports = [
diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 219ca9fc13a9..906a4c8cf58a 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -47,22 +47,18 @@ let
   '';
   confFile =
     if cfg.checkconf then
-      pkgs.runCommand "unbound-checkconf"
-        {
-          preferLocalBuild = true;
-        }
-        ''
-          cp ${confFileUnchecked} unbound.conf
-
-          # fake stateDir which is not accessible in the sandbox
-          mkdir -p $PWD/state
-          sed -i unbound.conf \
-            -e '/auto-trust-anchor-file/d' \
-            -e "s|${cfg.stateDir}|$PWD/state|"
-          ${cfg.package}/bin/unbound-checkconf unbound.conf
-
-          cp ${confFileUnchecked} $out
-        ''
+      pkgs.runCommand "unbound-checkconf" { } ''
+        cp ${confFileUnchecked} unbound.conf
+
+        # fake stateDir which is not accessible in the sandbox
+        mkdir -p $PWD/state
+        sed -i unbound.conf \
+          -e '/auto-trust-anchor-file/d' \
+          -e "s|${cfg.stateDir}|$PWD/state|"
+        ${cfg.package}/bin/unbound-checkconf unbound.conf
+
+        cp ${confFileUnchecked} $out
+      ''
     else
       confFileUnchecked;
 
diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index dd322f468f3b..70cee2b1604e 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -10,7 +10,7 @@ with lib;
 let
   cfg = config.services.xrdp;
 
-  confDir = pkgs.runCommand "xrdp.conf" { preferLocalBuild = true; } ''
+  confDir = pkgs.runCommand "xrdp.conf" { } ''
     mkdir -p $out
 
     cp -r ${cfg.package}/etc/xrdp/* $out
diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 0b08ce76c9ec..9380d9710462 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -21,24 +21,19 @@ let
 
   polkitEnabled = config.security.polkit.enable;
 
-  additionalBackends =
-    pkgs.runCommand "additional-cups-backends"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p $out
-        if [ ! -e ${cups.out}/lib/cups/backend/smb ]; then
-          mkdir -p $out/lib/cups/backend
-          ln -sv ${pkgs.samba}/bin/smbspool $out/lib/cups/backend/smb
-        fi
-
-        # Provide support for printing via HTTPS.
-        if [ ! -e ${cups.out}/lib/cups/backend/https ]; then
-          mkdir -p $out/lib/cups/backend
-          ln -sv ${cups.out}/lib/cups/backend/ipp $out/lib/cups/backend/https
-        fi
-      '';
+  additionalBackends = pkgs.runCommand "additional-cups-backends" { } ''
+    mkdir -p $out
+    if [ ! -e ${cups.out}/lib/cups/backend/smb ]; then
+      mkdir -p $out/lib/cups/backend
+      ln -sv ${pkgs.samba}/bin/smbspool $out/lib/cups/backend/smb
+    fi
+
+    # Provide support for printing via HTTPS.
+    if [ ! -e ${cups.out}/lib/cups/backend/https ]; then
+      mkdir -p $out/lib/cups/backend
+      ln -sv ${cups.out}/lib/cups/backend/ipp $out/lib/cups/backend/https
+    fi
+  '';
 
   # Here we can enable additional backends, filters, etc. that are not
   # part of CUPS itself, e.g. the SMB backend is part of Samba.  Since
diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index b6e43097f2d6..df2b0bdcb347 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -108,7 +108,7 @@ in
           pkgs.runCommand "crontabs"
             {
               inherit allFiles;
-              preferLocalBuild = true;
+
             }
             ''
               touch $out
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index f88e8db6fa5b..5881f53c5662 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -445,16 +445,12 @@ let
         '';
       };
     in
-    pkgs.runCommand "akkoma-env"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir -p "$out/bin"
+    pkgs.runCommand "akkoma-env" { } ''
+      mkdir -p "$out/bin"
 
-        ln -r -s ${escapeShellArg script} "$out/bin/pleroma"
-        ln -r -s ${escapeShellArg script} "$out/bin/pleroma_ctl"
-      '';
+      ln -r -s ${escapeShellArg script} "$out/bin/pleroma"
+      ln -r -s ${escapeShellArg script} "$out/bin/pleroma_ctl"
+    '';
 
   userWrapper = pkgs.writeShellApplication {
     name = "pleroma_ctl";
@@ -497,28 +493,23 @@ let
   staticDir = ex.":pleroma".":instance".static_dir;
   uploadDir = ex.":pleroma".":instance".upload_dir;
 
-  staticFiles =
-    pkgs.runCommand "akkoma-static"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        ${concatStringsSep "\n" (
-          mapAttrsToList (key: val: ''
-            mkdir -p $out/frontends/${escapeShellArg val.name}/
-            ln -s ${escapeShellArg val.package} $out/frontends/${escapeShellArg val.name}/${escapeShellArg val.ref}
-          '') cfg.frontends
-        )}
-
-        ${optionalString (cfg.extraStatic != null) (
-          concatStringsSep "\n" (
-            mapAttrsToList (key: val: ''
-              mkdir -p "$out/$(dirname ${escapeShellArg key})"
-              ln -s ${escapeShellArg val} $out/${escapeShellArg key}
-            '') cfg.extraStatic
-          )
-        )}
-      '';
+  staticFiles = pkgs.runCommand "akkoma-static" { } ''
+    ${concatStringsSep "\n" (
+      mapAttrsToList (key: val: ''
+        mkdir -p $out/frontends/${escapeShellArg val.name}/
+        ln -s ${escapeShellArg val.package} $out/frontends/${escapeShellArg val.name}/${escapeShellArg val.ref}
+      '') cfg.frontends
+    )}
+
+    ${optionalString (cfg.extraStatic != null) (
+      concatStringsSep "\n" (
+        mapAttrsToList (key: val: ''
+          mkdir -p "$out/$(dirname ${escapeShellArg key})"
+          ln -s ${escapeShellArg val} $out/${escapeShellArg key}
+        '') cfg.extraStatic
+      )
+    )}
+  '';
 in
 {
   options = {
diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 412a36c29c90..7d2c1ec793e3 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -168,7 +168,7 @@ let
       dontPatch = true;
       dontConfigure = true;
       dontBuild = true;
-      preferLocalBuild = true;
+
     }
   ) cfg.plugins;
 
@@ -201,7 +201,7 @@ let
         dontPatch = true;
         dontConfigure = true;
         dontBuild = true;
-        preferLocalBuild = true;
+
       };
 
   mattermostConfWithoutPlugins = recursiveUpdate {
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index dc2464c065e4..d2dfb5eca5ec 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -75,7 +75,7 @@ let
     pkgs.runCommand "mediawiki-scripts"
       {
         nativeBuildInputs = [ pkgs.makeWrapper ];
-        preferLocalBuild = true;
+
       }
       ''
         mkdir -p $out/bin
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index f5ffd2c46a81..40985c91fa25 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -52,27 +52,22 @@ let
     };
   };
 
-  webroot =
-    pkgs.runCommand "${overridePackage.name or "nextcloud"}-with-apps"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        mkdir $out
-        ln -sfv "${overridePackage}"/* "$out"
-        ${lib.concatStrings (
-          lib.mapAttrsToList (
-            name: store:
-            lib.optionalString (store.enabled && store ? linkTarget) ''
-              if [ -e "$out"/${name} ]; then
-                echo "Didn't expect ${name} already in $out!"
-                exit 1
-              fi
-              ln -sfTv ${store.linkTarget} "$out"/${name}
-            ''
-          ) appStores
-        )}
-      '';
+  webroot = pkgs.runCommand "${overridePackage.name or "nextcloud"}-with-apps" { } ''
+    mkdir $out
+    ln -sfv "${overridePackage}"/* "$out"
+    ${lib.concatStrings (
+      lib.mapAttrsToList (
+        name: store:
+        lib.optionalString (store.enabled && store ? linkTarget) ''
+          if [ -e "$out"/${name} ]; then
+            echo "Didn't expect ${name} already in $out!"
+            exit 1
+          fi
+          ln -sfTv ${store.linkTarget} "$out"/${name}
+        ''
+      ) appStores
+    )}
+  '';
 
   inherit (cfg) datadir;
 
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 72d4d67cd6cf..52c4a16fddf2 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -328,7 +328,7 @@ let
           {
             inherit srcs;
             nativeBuildInputs = [ pkgs.yq-go ];
-            preferLocalBuild = true;
+
           }
           ''
             mkdir -p $out
diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 5950a6116b70..780c892615c5 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -433,7 +433,7 @@ let
     pkgs.runCommand "php.ini"
       {
         options = cfg.phpOptions;
-        preferLocalBuild = true;
+
       }
       ''
         cat ${php}/etc/php.ini > $out
diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 34845589fabe..2af5e6b831ef 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -39,7 +39,7 @@ let
     pkgs.runCommand "php.ini"
       {
         inherit (poolOpts) phpPackage phpOptions;
-        preferLocalBuild = true;
+
         passAsFile = [ "phpOptions" ];
       }
       ''
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 78cfce01201c..f16334fdee42 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -41,7 +41,7 @@ let
     in
     pkgs.runCommand "xmonad"
       {
-        preferLocalBuild = true;
+
         nativeBuildInputs = [ pkgs.makeWrapper ];
       }
       (
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 517305daab25..f56063478e32 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -130,7 +130,7 @@ let
       {
         fontpath = optionalString (cfg.fontPath != null) ''FontPath "${cfg.fontPath}"'';
         inherit (cfg) config;
-        preferLocalBuild = true;
+
       }
       ''
         echo 'Section "Files"' >> $out
@@ -909,7 +909,7 @@ in
             options
             ;
           nativeBuildInputs = with pkgs.buildPackages; [ xkbvalidate ];
-          preferLocalBuild = true;
+
         }
         ''
           ${optionalString (
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 8f5355c75140..32c64dd927fc 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -63,7 +63,7 @@ let
   baseSystem = pkgs.stdenvNoCC.mkDerivation (
     {
       name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
-      preferLocalBuild = true;
+
       passAsFile = [ "extraDependencies" ];
       buildCommand = systemBuilder;
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index c4275d0410c3..6487643f5b66 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -15,19 +15,14 @@ let
   # We check the source code in a derivation that does not depend on the
   # system configuration so that most users don't have to redo the check and require
   # the necessary dependencies.
-  checkedSource =
-    pkgs.runCommand "systemd-boot"
-      {
-        preferLocalBuild = true;
-      }
-      ''
-        install -m755 -D ${./systemd-boot-builder.py} $out
-        ${lib.getExe pkgs.buildPackages.mypy} \
-          --no-implicit-optional \
-          --disallow-untyped-calls \
-          --disallow-untyped-defs \
-          $out
-      '';
+  checkedSource = pkgs.runCommand "systemd-boot" { } ''
+    install -m755 -D ${./systemd-boot-builder.py} $out
+    ${lib.getExe pkgs.buildPackages.mypy} \
+      --no-implicit-optional \
+      --disallow-untyped-calls \
+      --disallow-untyped-defs \
+      $out
+  '';
 
   edk2ShellEspPath = "efi/edk2-uefi-shell/shell.efi";
 
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index c87b3ecef4da..240335e65295 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -228,7 +228,7 @@ let
     pkgs.runCommand "link-units"
       {
         allowedReferences = [ extraUtils ];
-        preferLocalBuild = true;
+
       }
       (
         ''
@@ -248,7 +248,7 @@ let
     pkgs.runCommand "udev-rules"
       {
         allowedReferences = [ extraUtils ];
-        preferLocalBuild = true;
+
       }
       ''
         mkdir -p $out
@@ -396,7 +396,7 @@ let
           pkgs.runCommand "multipath.conf"
             {
               src = config.environment.etc."multipath.conf".text;
-              preferLocalBuild = true;
+
             }
             ''
               target=$out
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 3c827c3d6627..86b5d8318f42 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -575,7 +575,7 @@ in
           dir: links:
           pkgs.runCommand "${dir}"
             {
-              preferLocalBuild = true;
+
               packages = cfg.packages;
             }
             ''
diff --git a/nixos/modules/tasks/filesystems/vboxsf.nix b/nixos/modules/tasks/filesystems/vboxsf.nix
index 3271351a5bca..a27f10a83f45 100644
--- a/nixos/modules/tasks/filesystems/vboxsf.nix
+++ b/nixos/modules/tasks/filesystems/vboxsf.nix
@@ -11,7 +11,7 @@ let
 
   inInitrd = config.boot.initrd.supportedFilesystems.vboxsf or false;
 
-  package = pkgs.runCommand "mount.vboxsf" { preferLocalBuild = true; } ''
+  package = pkgs.runCommand "mount.vboxsf" { } ''
     mkdir -p $out/bin
     cp ${pkgs.linuxPackages.virtualboxGuestAdditions}/bin/mount.vboxsf $out/bin
   '';
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index a88eb8b0ca64..347803984ae0 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -534,7 +534,7 @@ let
     mapAttrsToList (name: { description, ... }: ''- `"${name}"` to ${description};'') tempaddrValues
   );
 
-  hostidFile = pkgs.runCommand "gen-hostid" { preferLocalBuild = true; } ''
+  hostidFile = pkgs.runCommand "gen-hostid" { } ''
     hi="${cfg.hostId}"
     ${
       if pkgs.stdenv.hostPlatform.isBigEndian then
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 5f01142b4a13..3f3f3c8581ff 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -22,7 +22,7 @@ let
           "man"
         ];
         inherit (cfg.package) meta;
-        preferLocalBuild = true;
+
       }
       ''
         mkdir -p $out/bin
@@ -313,7 +313,7 @@ in
         (pkgs.runCommand "podman-tmpfiles-nixos"
           {
             package = cfg.package;
-            preferLocalBuild = true;
+
           }
           ''
             mkdir -p $out/lib/tmpfiles.d/
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 18d0a9937152..ce87dd93f230 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1464,7 +1464,7 @@ in
     system.build.vm =
       hostPkgs.runCommand "nixos-vm"
         {
-          preferLocalBuild = true;
+
           meta.mainProgram = "run-${config.system.name}-vm";
         }
         ''
diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..12abb2168735 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -192,7 +192,7 @@ let
         echo "file initrd ${build.netbootRamdisk}/initrd" >> $out/nix-support/hydra-build-products
         echo "file ipxe ${build.netbootIpxeScript}/netboot.ipxe" >> $out/nix-support/hydra-build-products
       '';
-      preferLocalBuild = true;
+
     };
 
 in
@@ -472,7 +472,7 @@ rec {
             }
           );
         }).config.system.build.toplevel;
-      preferLocalBuild = true;
+
     } "mkdir $out; ln -s $toplevel $out/dummy"
   );
 
diff --git a/nixos/tests/activation/bashless-closure.nix b/nixos/tests/activation/bashless-closure.nix
index 660090dd30c3..4aad45073316 100644
--- a/nixos/tests/activation/bashless-closure.nix
+++ b/nixos/tests/activation/bashless-closure.nix
@@ -32,8 +32,6 @@ in
 
     exportReferencesGraph.closure = [ machine.toplevel ];
 
-    preferLocalBuild = true;
-
     nativeBuildInputs = [
       jq
     ];
@@ -55,8 +53,6 @@ in
   initrd = stdenvNoCC.mkDerivation {
     name = "bashless-closure-initrd";
 
-    preferLocalBuild = true;
-
     nativeBuildInputs = [
       zstd
       cpio
diff --git a/nixos/tests/apparmor/default.nix b/nixos/tests/apparmor/default.nix
index e2667df8ec80..92c014c43ca8 100644
--- a/nixos/tests/apparmor/default.nix
+++ b/nixos/tests/apparmor/default.nix
@@ -82,7 +82,7 @@ in
               "${getExe' pkgs.diffutils "diff"} -u ${
                 pkgs.writeText "expected.rules" (import ./makeExpectedPolicies.nix { inherit pkgs; })
               } ${
-                pkgs.runCommand "actual.rules" { preferLocalBuild = true; } ''
+                pkgs.runCommand "actual.rules" { } ''
                   ${getExe pkgs.gnused} -e 's:^[^ ]* ${builtins.storeDir}/[^,/-]*-\([^/,]*\):\1 \0:' ${
                     pkgs.apparmorRulesFromClosure {
                       name = "ping";
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index c4d618ca3bca..72cb266388b0 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -8,7 +8,6 @@
             system = "${pkgs.stdenv.hostPlatform.system}";
             builder = "/bin/sh";
             allowSubstitutes = false;
-            preferLocalBuild = true;
             args = ["-c" "echo success > $out; exit 0"];
           };
         }
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index d9df8f820ee7..d934fca4fa9a 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -222,7 +222,6 @@ let
                   builder = "/bin/sh";
                   args = ["-c" "echo nixos-enter build > $out"];
                   system = builtins.currentSystem;
-                  preferLocalBuild = true;
               }'
               """
           )
diff --git a/nixos/tests/qemu-vm-store.nix b/nixos/tests/qemu-vm-store.nix
index 1824ef559159..84662121fdb6 100644
--- a/nixos/tests/qemu-vm-store.nix
+++ b/nixos/tests/qemu-vm-store.nix
@@ -36,7 +36,6 @@
         builder = "/bin/sh";
         args = ["-c" "echo something > $out"];
         system = builtins.currentSystem;
-        preferLocalBuild = true;
       }'
     """
 
diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 603484e91839..e01f3b734954 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -164,7 +164,7 @@ runCommand drvName
       #!${bash}/bin/bash
       ${fhsEnv}/bin/${drvName}-fhs-env ${androidStudioForPlatform}/bin/studio.sh "$@"
     '';
-    preferLocalBuild = true;
+
     passthru = {
       unwrapped = androidStudioForPlatform;
     };
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index dc6a329a91fb..1acce6f6131c 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -285,7 +285,7 @@ let
             ''}
             exec ${fhsEnv}/bin/${drvName}-fhs-env ${lib.getExe androidStudio} "$@"
           '';
-        preferLocalBuild = true;
+
         passthru =
           let
             withSdk = androidSdk: mkAndroidStudioWrapper { inherit androidStudio androidSdk; };
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 52e7c1c0c797..01007ec48982 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -55,8 +55,6 @@ runCommand (lib.appendToName "with-packages" emacs).name
       makeBinaryWrapper
     ];
 
-    preferLocalBuild = true;
-
     # Store all paths we want to add to emacs here, so that we only need to add
     # one path to the load lists
     deps =
diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index 14532161233b..ab815f167738 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -45,129 +45,124 @@ let
 in
 
 with stdenv;
-lib.makeOverridable mkDerivation (
-  rec {
-    inherit pname version src;
-    passthru.buildNumber = buildNumber;
-    passthru.tests = args.passthru.tests;
-    meta = args.meta // {
-      mainProgram = pname;
-    };
-
-    desktopItem = makeDesktopItem {
-      name = pname;
-      exec = pname;
-      comment = lib.replaceStrings [ "\n" ] [ " " ] meta.longDescription;
-      desktopName = product;
-      genericName = meta.description;
-      categories = [ "Development" ];
-      icon = pname;
-      startupWMClass = wmClass;
-    };
-
-    vmoptsIDE = if hiName == "WEBSTORM" then "WEBIDE" else hiName;
-    vmoptsFile = lib.optionalString (vmopts != null) (writeText vmoptsName vmopts);
-
-    nativeBuildInputs = [
-      makeWrapper
-      patchelf
-      unzip
-      autoPatchelfHook
-    ];
-    buildInputs = extraBuildInputs;
-
-    postPatch = ''
-      rm -rf jbr
-      # When using the IDE as a remote backend using gateway, it expects the jbr directory to contain the jdk
-      ln -s ${jdk.home} jbr
-
-      if [ -d "plugins/remote-dev-server" ]; then
-        patch -F3 -p1 < ${../patches/jetbrains-remote-dev.patch}
-      fi
-
-      vmopts_file=bin/linux/${vmoptsName}
+lib.makeOverridable mkDerivation rec {
+  inherit pname version src;
+  passthru.buildNumber = buildNumber;
+  passthru.tests = args.passthru.tests;
+  meta = args.meta // {
+    mainProgram = pname;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    comment = lib.replaceStrings [ "\n" ] [ " " ] meta.longDescription;
+    desktopName = product;
+    genericName = meta.description;
+    categories = [ "Development" ];
+    icon = pname;
+    startupWMClass = wmClass;
+  };
+
+  vmoptsIDE = if hiName == "WEBSTORM" then "WEBIDE" else hiName;
+  vmoptsFile = lib.optionalString (vmopts != null) (writeText vmoptsName vmopts);
+
+  nativeBuildInputs = [
+    makeWrapper
+    patchelf
+    unzip
+    autoPatchelfHook
+  ];
+  buildInputs = extraBuildInputs;
+
+  postPatch = ''
+    rm -rf jbr
+    # When using the IDE as a remote backend using gateway, it expects the jbr directory to contain the jdk
+    ln -s ${jdk.home} jbr
+
+    if [ -d "plugins/remote-dev-server" ]; then
+      patch -F3 -p1 < ${../patches/jetbrains-remote-dev.patch}
+    fi
+
+    vmopts_file=bin/linux/${vmoptsName}
+    if [[ ! -f $vmopts_file ]]; then
+      vmopts_file=bin/${vmoptsName}
       if [[ ! -f $vmopts_file ]]; then
-        vmopts_file=bin/${vmoptsName}
-        if [[ ! -f $vmopts_file ]]; then
-          echo "ERROR: $vmopts_file not found"
-          exit 1
-        fi
-      fi
-      echo -Djna.library.path=${
-        lib.makeLibraryPath [
-          libsecret
-          e2fsprogs
-          libnotify
-          # Required for Help -> Collect Logs
-          # in at least rider and goland
-          udev
-        ]
-      } >> $vmopts_file
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/{bin,$pname,share/pixmaps,share/icons/hicolor/scalable/apps}
-      cp -a . $out/$pname
-      [[ -f $out/$pname/bin/${loName}.png ]] && ln -s $out/$pname/bin/${loName}.png $out/share/pixmaps/${pname}.png
-      [[ -f $out/$pname/bin/${loName}.svg ]] && ln -s $out/$pname/bin/${loName}.svg $out/share/pixmaps/${pname}.svg \
-        && ln -s $out/$pname/bin/${loName}.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
-      cp ${libdbm}/lib/libdbm.so $out/$pname/bin/libdbm.so
-      cp ${fsnotifier}/bin/fsnotifier $out/$pname/bin/fsnotifier
-
-      jdk=${jdk.home}
-      item=${desktopItem}
-
-      needsWrapping=()
-
-      if [ -f "$out/$pname/bin/${loName}" ]; then
-        needsWrapping+=("$out/$pname/bin/${loName}")
-      fi
-      if [ -f "$out/$pname/bin/${loName}.sh" ]; then
-        needsWrapping+=("$out/$pname/bin/${loName}.sh")
+        echo "ERROR: $vmopts_file not found"
+        exit 1
       fi
-
-      for launcher in "''${needsWrapping[@]}"
-      do
-        wrapProgram  "$launcher" \
-          --prefix PATH : "${
-            lib.makeBinPath [
-              jdk
-              coreutils
-              gnugrep
-              which
-              git
-            ]
-          }" \
-          --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
-          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdPath}" \
-          ${lib.concatStringsSep " " extraWrapperArgs} \
-          --set-default JDK_HOME "$jdk" \
-          --set-default ANDROID_JAVA_HOME "$jdk" \
-          --set-default JAVA_HOME "$jdk" \
-          --set-default JETBRAINS_CLIENT_JDK "$jdk" \
-          --set-default ${hiName}_JDK "$jdk" \
-          --set-default LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
-          --set-default ${vmoptsIDE}_VM_OPTIONS ${vmoptsFile}
-      done
-
-      launcher="$out/$pname/bin/${loName}"
-      if [ ! -e "$launcher" ]; then
-        launcher+=.sh
-      fi
-
-      ln -s "$launcher" $out/bin/$pname
-      rm -rf $out/$pname/plugins/remote-dev-server/selfcontained/
-      echo -e '#!/usr/bin/env bash\n'"$out/$pname/bin/remote-dev-server.sh"' "$@"' > $out/$pname/bin/remote-dev-server-wrapped.sh
-      chmod +x $out/$pname/bin/remote-dev-server-wrapped.sh
-      ln -s "$out/$pname/bin/remote-dev-server-wrapped.sh" $out/bin/$pname-remote-dev-server
-      ln -s "$item/share/applications" $out/share
-
-      runHook postInstall
-    '';
-  }
-  // lib.optionalAttrs (!(meta.license.free or true)) {
-    preferLocalBuild = true;
-  }
-)
+    fi
+    echo -Djna.library.path=${
+      lib.makeLibraryPath [
+        libsecret
+        e2fsprogs
+        libnotify
+        # Required for Help -> Collect Logs
+        # in at least rider and goland
+        udev
+      ]
+    } >> $vmopts_file
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,$pname,share/pixmaps,share/icons/hicolor/scalable/apps}
+    cp -a . $out/$pname
+    [[ -f $out/$pname/bin/${loName}.png ]] && ln -s $out/$pname/bin/${loName}.png $out/share/pixmaps/${pname}.png
+    [[ -f $out/$pname/bin/${loName}.svg ]] && ln -s $out/$pname/bin/${loName}.svg $out/share/pixmaps/${pname}.svg \
+      && ln -s $out/$pname/bin/${loName}.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
+    cp ${libdbm}/lib/libdbm.so $out/$pname/bin/libdbm.so
+    cp ${fsnotifier}/bin/fsnotifier $out/$pname/bin/fsnotifier
+
+    jdk=${jdk.home}
+    item=${desktopItem}
+
+    needsWrapping=()
+
+    if [ -f "$out/$pname/bin/${loName}" ]; then
+      needsWrapping+=("$out/$pname/bin/${loName}")
+    fi
+    if [ -f "$out/$pname/bin/${loName}.sh" ]; then
+      needsWrapping+=("$out/$pname/bin/${loName}.sh")
+    fi
+
+    for launcher in "''${needsWrapping[@]}"
+    do
+      wrapProgram  "$launcher" \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            jdk
+            coreutils
+            gnugrep
+            which
+            git
+          ]
+        }" \
+        --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdPath}" \
+        ${lib.concatStringsSep " " extraWrapperArgs} \
+        --set-default JDK_HOME "$jdk" \
+        --set-default ANDROID_JAVA_HOME "$jdk" \
+        --set-default JAVA_HOME "$jdk" \
+        --set-default JETBRAINS_CLIENT_JDK "$jdk" \
+        --set-default ${hiName}_JDK "$jdk" \
+        --set-default LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
+        --set-default ${vmoptsIDE}_VM_OPTIONS ${vmoptsFile}
+    done
+
+    launcher="$out/$pname/bin/${loName}"
+    if [ ! -e "$launcher" ]; then
+      launcher+=.sh
+    fi
+
+    ln -s "$launcher" $out/bin/$pname
+    rm -rf $out/$pname/plugins/remote-dev-server/selfcontained/
+    echo -e '#!/usr/bin/env bash\n'"$out/$pname/bin/remote-dev-server.sh"' "$@"' > $out/$pname/bin/remote-dev-server-wrapped.sh
+    chmod +x $out/$pname/bin/remote-dev-server-wrapped.sh
+    ln -s "$out/$pname/bin/remote-dev-server-wrapped.sh" $out/bin/$pname-remote-dev-server
+    ln -s "$item/share/applications" $out/share
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
index a8e99c265e7a..078be4c281e4 100644
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation {
     sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
   '';
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     makeWrapper
   ];
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 5c91bac0b11b..cdf240187702 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -335,8 +335,6 @@ let
           runHook postBuild
         '';
 
-        preferLocalBuild = true;
-
         nativeBuildInputs = [
           makeWrapper
           lndir
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 477947f3bf35..6f8ea0d219a8 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3321,7 +3321,7 @@ assertNoAdditions {
             ]
           ))
         ];
-        preferLocalBuild = true;
+
         installPhase = ''
           install -Dt $out/bin ftplugin/evinceSync.py
         '';
@@ -3337,7 +3337,7 @@ assertNoAdditions {
           '';
     in
     super.sved.overrideAttrs (old: {
-      preferLocalBuild = true;
+
       postPatch = ''
         rm ftplugin/evinceSync.py
         install -m 544 ${pythonWrapper} ftplugin/evinceSync.py
diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index c5c8aa05793d..5fd708f77d67 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -22,8 +22,6 @@
       hash = "sha256-pSPAupp3xLlbODE2BGu1Xiiiu1Y6D4gG4HhZwccAZ2E=";
     };
 
-    preferLocalBuild = true;
-
     installPhase = ''
       runHook preInstall
 
diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
index aa11b56cd8f5..44d71a15346c 100644
--- a/pkgs/applications/misc/blucontrol/wrapper.nix
+++ b/pkgs/applications/misc/blucontrol/wrapper.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation {
   '';
 
   # trivial derivation
-  preferLocalBuild = true;
 
   meta = with lib; {
     description = "Configurable blue light filter";
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a8f86d0bdd8f..149ff36a18f2 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -561,8 +561,6 @@ let
           #############################
         '';
 
-      preferLocalBuild = true;
-
       libs = lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
       gtk_modules = map (x: x + x.gtkModule) gtk_modules;
 
diff --git a/pkgs/applications/networking/browsers/palemoon/bin.nix b/pkgs/applications/networking/browsers/palemoon/bin.nix
index 10841acb7672..7334cddbbb38 100644
--- a/pkgs/applications/networking/browsers/palemoon/bin.nix
+++ b/pkgs/applications/networking/browsers/palemoon/bin.nix
@@ -27,8 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = finalAttrs.passthru.sources."gtk${if withGTK3 then "3" else "2"}";
 
-  preferLocalBuild = true;
-
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index ab44afb750d5..205532502d23 100644
--- a/pkgs/applications/networking/cluster/helm/wrapper.nix
+++ b/pkgs/applications/networking/cluster/helm/wrapper.nix
@@ -37,8 +37,6 @@ let
         pluginsDir
       ];
 
-      preferLocalBuild = true;
-
       nativeBuildInputs = [ makeWrapper ];
       passthru = {
         inherit pluginsDir;
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 5240664a0f1a..a607d4c27048 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
   sourceRoot = ".";
-  preferLocalBuild = true;
+
   passthru.icaroot = "${placeholder "out"}/opt/citrix-icaclient";
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index ea7e86b4295e..32708fe79a91 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -150,7 +150,6 @@ mkDerivation rec {
 
   dontStrip = true;
   dontWrapQtApps = true;
-  preferLocalBuild = true;
 
   passthru.updateScript = ./update-teamviewer.sh;
 
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index f597da73c190..f4087f88dd75 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -140,9 +140,6 @@ stdenv.mkDerivation rec {
     installManPage $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/*
   '';
 
-  # This is primarily an IO bound build; there's little benefit to building remotely.
-  preferLocalBuild = true;
-
   # Stripping causes the program to core dump.
   dontStrip = true;
 
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index f2af8b405600..cde09463a195 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation {
       ln -s ${unwrapped}/bin/$f $out/bin
     done
   '';
-  preferLocalBuild = true;
 
   inherit (unwrapped) meta passthru;
 }
diff --git a/pkgs/applications/video/mpv/scripts.nix b/pkgs/applications/video/mpv/scripts.nix
index b90501c0e7cf..2956f0bb11b7 100644
--- a/pkgs/applications/video/mpv/scripts.nix
+++ b/pkgs/applications/video/mpv/scripts.nix
@@ -30,7 +30,7 @@ let
                 runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid"
                   {
                     meta.maintainers = with lib.maintainers; [ nicoo ];
-                    preferLocalBuild = true;
+
                   }
                   ''
                     if [ -e "${fullScriptPath}" ]; then
@@ -56,7 +56,7 @@ let
                   runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir"
                     {
                       meta.maintainers = with lib.maintainers; [ nicoo ];
-                      preferLocalBuild = true;
+
                     }
                     ''
                       die() {
diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index d078790ee3cc..af8e3b31a7c5 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -42,7 +42,6 @@ lib.makeOverridable (
       in
       {
         dontBuild = true;
-        preferLocalBuild = true;
 
         # Prevent `patch` from emitting `.orig` files (that end up in the output)
         patchFlags = [
diff --git a/pkgs/applications/virtualization/cri-o/wrapper.nix b/pkgs/applications/virtualization/cri-o/wrapper.nix
index 0b4bffb90528..bdc985e98adf 100644
--- a/pkgs/applications/virtualization/cri-o/wrapper.nix
+++ b/pkgs/applications/virtualization/cri-o/wrapper.nix
@@ -31,8 +31,6 @@ runCommand cri-o-unwrapped.name
     name = "${cri-o-unwrapped.pname}-wrapper-${cri-o-unwrapped.version}";
     inherit (cri-o-unwrapped) pname version passthru;
 
-    preferLocalBuild = true;
-
     meta = removeAttrs cri-o-unwrapped.meta [ "outputsToInstall" ];
 
     outputs = [
diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
index 68af7c5bcae2..f6e4a8a8b3e4 100644
--- a/pkgs/applications/window-managers/taffybar/default.nix
+++ b/pkgs/applications/window-managers/taffybar/default.nix
@@ -27,9 +27,6 @@ stdenv.mkDerivation {
       --set NIX_GHC "${taffybarEnv}/bin/ghc"
   '';
 
-  # Trivial derivation
-  preferLocalBuild = true;
-
   # For hacking purposes
   passthru.env = taffybarEnv;
   buildInputs = [ taffybarEnv ];
diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
index 43831003b6e6..ea109b762469 100644
--- a/pkgs/applications/window-managers/wayfire/wrapper.nix
+++ b/pkgs/applications/window-managers/wayfire/wrapper.nix
@@ -24,8 +24,6 @@ symlinkJoin {
     done
   '';
 
-  preferLocalBuild = true;
-
   passthru = wayfire.passthru // {
     unwrapped = wayfire;
   };
diff --git a/pkgs/applications/window-managers/xmonad/wrapper.nix b/pkgs/applications/window-managers/xmonad/wrapper.nix
index 3c20061e2526..9582800938b6 100644
--- a/pkgs/applications/window-managers/xmonad/wrapper.nix
+++ b/pkgs/applications/window-managers/xmonad/wrapper.nix
@@ -21,7 +21,4 @@ stdenv.mkDerivation {
       --set XMONAD_GHC "${xmonadEnv}/bin/ghc" \
       --set XMONAD_XMESSAGE "${xmessage}/bin/xmessage"
   '';
-
-  # trivial derivation
-  preferLocalBuild = true;
 }
diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
index 0ef27887820a..eb526b410669 100644
--- a/pkgs/build-support/binary-cache/default.nix
+++ b/pkgs/build-support/binary-cache/default.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation {
 
   exportReferencesGraph.closure = rootPaths;
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     coreutils
     jq
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 8f5613e9e7bb..978aff778b78 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -167,8 +167,6 @@ stdenvNoCC.mkDerivation {
   pname = targetPrefix + (if name != "" then name else "${bintoolsName}-wrapper");
   version = optionalString (bintools != null) bintoolsVersion;
 
-  preferLocalBuild = true;
-
   outputs = [ "out" ] ++ optionals propagateDoc ([ "man" ] ++ optional (bintools ? info) "info");
 
   passthru = {
diff --git a/pkgs/build-support/build-fhsenv-chroot/env.nix b/pkgs/build-support/build-fhsenv-chroot/env.nix
index a6632801837b..c394f889f1df 100644
--- a/pkgs/build-support/build-fhsenv-chroot/env.nix
+++ b/pkgs/build-support/build-fhsenv-chroot/env.nix
@@ -285,5 +285,5 @@ stdenv.mkDerivation {
     cd $out
     ${lib.optionalString isMultiBuild extraBuildCommandsMulti}
   '';
-  preferLocalBuild = true;
+
 }
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 3cb8dce74f51..72ba3386c685 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -108,7 +108,7 @@ lib.makeOverridable (
         pathsToLinkJSON = builtins.toJSON pathsToLink;
         pkgs = builtins.toJSON chosenOutputs;
         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
-        preferLocalBuild = true;
+
         # XXX: The size is somewhat arbitrary
         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
       }
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index f5f6d7a98be5..fc143cf8d87c 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -397,8 +397,6 @@ stdenvNoCC.mkDerivation {
   pname = targetPrefix + (if name != "" then name else "${ccName}-wrapper");
   version = optionalString (cc != null) ccVersion;
 
-  preferLocalBuild = true;
-
   outputs = [
     "out"
   ]
diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index c255d2feaf13..897f47caa520 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -48,8 +48,6 @@ stdenvNoCC.mkDerivation {
 
   exportReferencesGraph.closure = rootPaths;
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     coreutils
     jq
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index aeb1ec0492d6..cfaad0ce5e7a 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -670,7 +670,7 @@ rec {
           pure = writeText "${baseName}-config.json" (
             builtins.toJSON {
               inherit created config architecture;
-              preferLocalBuild = true;
+
               os = "linux";
             }
           );
@@ -678,7 +678,7 @@ rec {
             runCommand "${baseName}-config.json"
               {
                 nativeBuildInputs = [ jq ];
-                preferLocalBuild = true;
+
               }
               ''
                 jq ".created = \"$(TZ=utc date --iso-8601="seconds")\"" ${pure} > $out
@@ -1165,7 +1165,7 @@ rec {
               layersJsonFile
               ;
             imageName = lib.toLower name;
-            preferLocalBuild = true;
+
             passthru.imageTag =
               if tag != null then
                 tag
@@ -1233,7 +1233,7 @@ rec {
             inherit conf;
             inherit (conf) imageName;
             inherit streamScript;
-            preferLocalBuild = true;
+
             passthru = passthru // {
               inherit (conf) imageTag;
               inherit conf;
diff --git a/pkgs/build-support/docker/nix-prefetch-docker.nix b/pkgs/build-support/docker/nix-prefetch-docker.nix
index 389e3be8efe5..c7fdb4dfa9f8 100644
--- a/pkgs/build-support/docker/nix-prefetch-docker.nix
+++ b/pkgs/build-support/docker/nix-prefetch-docker.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation {
       --set HOME /homeless-shelter
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Script used to obtain source hashes for dockerTools.pullImage";
     mainProgram = "nix-prefetch-docker";
diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix
index d851f982086d..2af6c4adcc24 100644
--- a/pkgs/build-support/fetchdocker/default.nix
+++ b/pkgs/build-support/fetchdocker/default.nix
@@ -59,7 +59,6 @@ in
 stdenv.mkDerivation {
   builder = ./fetchdocker-builder.sh;
   buildInputs = [ coreutils ];
-  preferLocalBuild = true;
 
   inherit
     name
diff --git a/pkgs/build-support/fetchdocker/generic-fetcher.nix b/pkgs/build-support/fetchdocker/generic-fetcher.nix
index 9d435231934e..ba74c542e8a4 100644
--- a/pkgs/build-support/fetchdocker/generic-fetcher.nix
+++ b/pkgs/build-support/fetchdocker/generic-fetcher.nix
@@ -92,8 +92,6 @@ stdenv.mkDerivation {
   outputHashMode = "flat";
   outputHash = sha256;
 
-  preferLocalBuild = true;
-
   impureEnvVars = [
     "DOCKER_USER"
     "DOCKER_PASS"
diff --git a/pkgs/build-support/fetchfossil/default.nix b/pkgs/build-support/fetchfossil/default.nix
index 9499841dd3ce..155551ebe67a 100644
--- a/pkgs/build-support/fetchfossil/default.nix
+++ b/pkgs/build-support/fetchfossil/default.nix
@@ -30,6 +30,6 @@ lib.fetchers.withNormalizedHash { } (
     outputHashMode = "recursive";
 
     inherit url rev;
-    preferLocalBuild = true;
+
   }
 )
diff --git a/pkgs/build-support/fetchgitlocal/default.nix b/pkgs/build-support/fetchgitlocal/default.nix
index cf6f22e6201e..dc3dd0a49633 100644
--- a/pkgs/build-support/fetchgitlocal/default.nix
+++ b/pkgs/build-support/fetchgitlocal/default.nix
@@ -16,7 +16,7 @@ lib.makeOverridable (
         {
           nativeBuildInputs = [ git ];
           dummy = builtins.currentTime; # impure, do every time
-          preferLocalBuild = true;
+
         }
         ''
           cd ${srcStr}
@@ -40,7 +40,7 @@ lib.makeOverridable (
       runCommand "put-in-nix"
         {
           nativeBuildInputs = [ git ];
-          preferLocalBuild = true;
+
         }
         ''
           mkdir $out
diff --git a/pkgs/build-support/fetchgx/default.nix b/pkgs/build-support/fetchgx/default.nix
index 49211c44949c..31d303e6037c 100644
--- a/pkgs/build-support/fetchgx/default.nix
+++ b/pkgs/build-support/fetchgx/default.nix
@@ -43,6 +43,5 @@ lib.fetchers.withNormalizedHash { } (
       mv vendor $out
     '';
 
-    preferLocalBuild = true;
   }
 )
diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
index 5f10c7eebf45..dddd5b0f6946 100644
--- a/pkgs/build-support/fetchrepoproject/default.nix
+++ b/pkgs/build-support/fetchrepoproject/default.nix
@@ -67,7 +67,6 @@ lib.fetchers.withNormalizedHash { } (
     inherit outputHash outputHashAlgo;
     outputHashMode = "recursive";
 
-    preferLocalBuild = true;
     enableParallelBuilding = true;
 
     impureEnvVars = fetchers.proxyImpureEnvVars ++ [
diff --git a/pkgs/build-support/fetchs3/default.nix b/pkgs/build-support/fetchs3/default.nix
index 5bebbb4f1e88..6df72a0e1ae0 100644
--- a/pkgs/build-support/fetchs3/default.nix
+++ b/pkgs/build-support/fetchs3/default.nix
@@ -38,8 +38,6 @@ lib.fetchers.withNormalizedHash { } (
         inherit outputHash outputHashAlgo;
         outputHashMode = if recursiveHash then "recursive" else "flat";
 
-        preferLocalBuild = true;
-
         AWS_DEFAULT_REGION = region;
       }
       // credentialAttrs
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5ffb70e3a9f8..806d43d79161 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -26,7 +26,7 @@ let
       name = "mirrors-list";
       strictDeps = true;
       builder = ./write-mirror-list.sh;
-      preferLocalBuild = true;
+
     }
     // mirrors
   );
diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index 83dfeca87fce..c82d7eeb74a4 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (
       } >> "$out"
     '';
 
-    preferLocalBuild = true;
   }
   // rest
 )
diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index cb0eb5635bee..de59999702fc 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -44,8 +44,6 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  preferLocalBuild = true;
-
   outputs = [ "out" ] ++ optionals propagateDoc ([ "man" ] ++ optional (pkg-config ? doc) "doc");
 
   passthru = {
diff --git a/pkgs/build-support/references-by-popularity/default.nix b/pkgs/build-support/references-by-popularity/default.nix
index f681559411e7..937d60ea5eac 100644
--- a/pkgs/build-support/references-by-popularity/default.nix
+++ b/pkgs/build-support/references-by-popularity/default.nix
@@ -10,7 +10,7 @@ runCommand "closure-paths"
   {
     exportReferencesGraph.graph = path;
     __structuredAttrs = true;
-    preferLocalBuild = true;
+
     nativeBuildInputs = [
       coreutils
       python3
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 6ad860d4fac9..90a081270b50 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -128,7 +128,7 @@ rec {
     pkgs.runCommand name
       {
         inherit constituents meta;
-        preferLocalBuild = true;
+
         _hydraAggregate = true;
       }
       ''
@@ -172,7 +172,7 @@ rec {
     }@args:
     stdenv.mkDerivation (
       {
-        preferLocalBuild = true;
+
         _hydraAggregate = true;
 
         dontConfigure = true;
diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index 090768d8afda..69c462f67814 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -79,7 +79,6 @@ let
   forcedAttrs = {
     doCheck = true;
     dontUnpack = true;
-    preferLocalBuild = true;
 
     buildPhase = ''
       runHook preBuild
diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 230cf8ca032a..8b1639da873b 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -7,7 +7,7 @@
 
 runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}"
   {
-    preferLocalBuild = true;
+
     strictDeps = true;
     inherit (rustc-unwrapped) outputs;
 
diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/tests.nix b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/tests.nix
index ac95f33b4840..013a46fbe9ad 100644
--- a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/tests.nix
+++ b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/tests.nix
@@ -12,7 +12,7 @@ let
   commonArgs = {
     __structuredAttrs = true;
     strictDeps = true;
-    preferLocalBuild = true;
+
     nativeBuildInputs = [ isDeclaredArray ];
   };
 
diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredMap/tests.nix b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredMap/tests.nix
index feb585adb508..a71510b9eb5f 100644
--- a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredMap/tests.nix
+++ b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredMap/tests.nix
@@ -12,7 +12,7 @@ let
   commonArgs = {
     __structuredAttrs = true;
     strictDeps = true;
-    preferLocalBuild = true;
+
     nativeBuildInputs = [ isDeclaredMap ];
   };
 
diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index 043b2f6868c9..bd9c2cbade89 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -48,7 +48,7 @@ optionalDeprecationWarning stdenvNoCC.mkDerivation (
     inherit name;
     builder = ./substitute.sh;
     inherit (args) src;
-    preferLocalBuild = true;
+
   }
   // args
   // lib.optionalAttrs (args ? substitutions) {
diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 7bb6862f0463..873dcee56bbe 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
     sha256 = "19skrhp10xx07hbd0lr3d619vj2im35d8p9rmb4v4zacci804q04";
   };
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
diff --git a/pkgs/by-name/al/alacritty-theme/package.nix b/pkgs/by-name/al/alacritty-theme/package.nix
index 0c23155628e6..57a295ecacef 100644
--- a/pkgs/by-name/al/alacritty-theme/package.nix
+++ b/pkgs/by-name/al/alacritty-theme/package.nix
@@ -19,7 +19,6 @@ stdenvNoCC.mkDerivation (self: {
 
   dontConfigure = true;
   dontBuild = true;
-  preferLocalBuild = true;
 
   sourceRoot = "${self.src.name}/themes";
   installPhase = ''
diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
index 0f4aae0c6cc0..f21cf8ce01a9 100644
--- a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -31,8 +31,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
diff --git a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
index f45fc84c8341..91b3254a3649 100644
--- a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
+++ b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
@@ -61,7 +61,7 @@ let
   ++ extraGSettingsOverridePackages;
 
 in
-runCommand "budgie-gsettings-overrides" { preferLocalBuild = true; } ''
+runCommand "budgie-gsettings-overrides" { } ''
   data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
   schema_dir="$data_dir/glib-2.0/schemas"
   mkdir -p "$schema_dir"
diff --git a/pkgs/by-name/bu/buildah/package.nix b/pkgs/by-name/bu/buildah/package.nix
index ff11b89b2182..4fd4989fb2ef 100644
--- a/pkgs/by-name/bu/buildah/package.nix
+++ b/pkgs/by-name/bu/buildah/package.nix
@@ -53,8 +53,6 @@ runCommand buildah-unwrapped.name
     name = "${buildah-unwrapped.pname}-wrapper-${buildah-unwrapped.version}";
     inherit (buildah-unwrapped) pname version passthru;
 
-    preferLocalBuild = true;
-
     meta = removeAttrs buildah-unwrapped.meta [ "outputsToInstall" ];
 
     outputs = [
diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
index ecbe130d8f5f..1443ef98d260 100644
--- a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -55,7 +55,7 @@ let
 in
 
 # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
-runCommand "cinnamon-gsettings-overrides" { preferLocalBuild = true; } ''
+runCommand "cinnamon-gsettings-overrides" { } ''
   data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
   schema_dir="$data_dir/glib-2.0/schemas"
 
diff --git a/pkgs/by-name/cl/clearlooks-phenix/package.nix b/pkgs/by-name/cl/clearlooks-phenix/package.nix
index 966616e2a36f..d1d88c4515d4 100644
--- a/pkgs/by-name/cl/clearlooks-phenix/package.nix
+++ b/pkgs/by-name/cl/clearlooks-phenix/package.nix
@@ -19,8 +19,6 @@ stdenv.mkDerivation rec {
     cp -r . $out/share/themes/Clearlooks-Phenix/
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "GTK3 port of the Clearlooks theme";
     longDescription = ''
diff --git a/pkgs/by-name/do/dotnetbuildhelpers/package.nix b/pkgs/by-name/do/dotnetbuildhelpers/package.nix
index 8ce5e346be81..7352e8a3be15 100644
--- a/pkgs/by-name/do/dotnetbuildhelpers/package.nix
+++ b/pkgs/by-name/do/dotnetbuildhelpers/package.nix
@@ -3,7 +3,7 @@
   mono,
   pkg-config,
 }:
-runCommand "dotnetbuildhelpers" { preferLocalBuild = true; } ''
+runCommand "dotnetbuildhelpers" { } ''
   target="$out/bin"
   mkdir -p "$target"
 
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index b0d5072db3a8..944d2273e468 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -191,7 +191,6 @@ let
     pname = "factorio-${if releaseType == "expansion" then "space-age" else releaseType}";
     inherit version src;
 
-    preferLocalBuild = true;
     dontBuild = true;
 
     installPhase = ''
diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index c22d3ea3f499..f398f80bb6ff 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -23,7 +23,6 @@ in
     stdenv.mkDerivation {
       name = "factorio-mod-directory";
 
-      preferLocalBuild = true;
       buildCommand = ''
         mkdir -p $out
         for modDrv in ${toString modDrvs}; do
@@ -57,7 +56,6 @@ in
       deps =
         deps ++ optionals allOptionalMods optionalDeps ++ optionals allRecommendedMods recommendedDeps;
 
-      preferLocalBuild = true;
       buildCommand = ''
         mkdir -p $out
         srcBase=$(basename $src)
diff --git a/pkgs/by-name/ge/geant4/datasets.nix b/pkgs/by-name/ge/geant4/datasets.nix
index 43f01a71b6ae..fa1924b4d7bf 100644
--- a/pkgs/by-name/ge/geant4/datasets.nix
+++ b/pkgs/by-name/ge/geant4/datasets.nix
@@ -22,7 +22,6 @@ let
         inherit sha256;
       };
 
-      preferLocalBuild = true;
       dontBuild = true;
       dontConfigure = true;
 
diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index af4dec8c0c3d..4b879fa81aa1 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -71,8 +71,6 @@ let
       desktopItem
       ;
 
-    preferLocalBuild = true;
-
     src = fetchurl {
       urls = [
         "https://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2"
@@ -111,8 +109,6 @@ let
   darwinPkg = stdenv.mkDerivation {
     inherit pname version meta;
 
-    preferLocalBuild = true;
-
     src = fetchurl {
       urls = [
         "https://download.geogebra.org/installers/5.0/GeoGebra-MacOS-Installer-withJava-${version}-x64.zip"
diff --git a/pkgs/by-name/gn/gnome-panel/wrapper.nix b/pkgs/by-name/gn/gnome-panel/wrapper.nix
index 230b25f91574..18a0968b93d5 100644
--- a/pkgs/by-name/gn/gnome-panel/wrapper.nix
+++ b/pkgs/by-name/gn/gnome-panel/wrapper.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation {
   # $output/lib/systemd/user is already a symlink
   dontMoveSystemdUserUnits = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/gr/gradle-completion/package.nix b/pkgs/by-name/gr/gradle-completion/package.nix
index 67c9555f9bb7..39b236897438 100644
--- a/pkgs/by-name/gr/gradle-completion/package.nix
+++ b/pkgs/by-name/gr/gradle-completion/package.nix
@@ -23,10 +23,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # we just move two files into $out,
-  # this shouldn't bother Hydra.
-  preferLocalBuild = true;
-
   dontBuild = true;
 
   installPhase = ''
diff --git a/pkgs/by-name/lh/lhapdf/pdf_sets.nix b/pkgs/by-name/lh/lhapdf/pdf_sets.nix
index 20b2fef93425..fc410bed78dd 100644
--- a/pkgs/by-name/lh/lhapdf/pdf_sets.nix
+++ b/pkgs/by-name/lh/lhapdf/pdf_sets.nix
@@ -15,8 +15,6 @@ let
         inherit sha256;
       };
 
-      preferLocalBuild = true;
-
       installPhase = ''
         mkdir -p $out/${name}/
         cp * $out/${name}/
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 9f335c07e569..4a830c9bd248 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -220,9 +220,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  # This is primarily an IO bound build; there's little benefit to building remotely
-  preferLocalBuild = true;
-
   # All binaries are already stripped
   dontStrip = true;
 
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 9cf1d6c891c1..cad715683437 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -155,8 +155,6 @@ stdenv.mkDerivation rec {
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
   patchelfFlags = [ "--no-clobber-old-sections" ];
 
-  preferLocalBuild = true;
-
   desktopItems = [
     (makeDesktopItem {
       name = "mullvad-browser";
diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
index 1af3a94b724f..ec16f0e42258 100644
--- a/pkgs/by-name/ne/neovim-qt/package.nix
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -32,8 +32,6 @@ stdenvNoCC.mkDerivation {
         ln -s ${unwrapped}/share/icons $out/share/icons
       '';
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [
     makeWrapper
   ];
diff --git a/pkgs/by-name/ne/nexus/package.nix b/pkgs/by-name/ne/nexus/package.nix
index 3076d36c5d3d..079c71417718 100644
--- a/pkgs/by-name/ne/nexus/package.nix
+++ b/pkgs/by-name/ne/nexus/package.nix
@@ -17,8 +17,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-oBappm8WRcgyD5HWqJKPbMHjlwCUo9y5+FtB2Kq1PCE=";
   };
 
-  preferLocalBuild = true;
-
   sourceRoot = "${pname}-${version}";
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/ni/nim-2_2/package.nix b/pkgs/by-name/ni/nim-2_2/package.nix
index 322d3711f903..73cccea7809e 100644
--- a/pkgs/by-name/ni/nim-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-2_2/package.nix
@@ -20,7 +20,7 @@ let
     stdenv.mkDerivation (finalAttrs: {
       name = "${targetPlatformConfig}-nim-wrapper-${nimUnwrapped.version}";
       inherit (nimUnwrapped) version;
-      preferLocalBuild = true;
+
       strictDeps = true;
 
       nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index fda9ba6fa8b4..67cd58e32c47 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -33,8 +33,6 @@ let
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
     );
 
-    preferLocalBuild = true;
-
     unpackCmd = "dpkg -x $curSrc source";
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/paper-gtk-theme/package.nix b/pkgs/by-name/pa/paper-gtk-theme/package.nix
index 70d67366707d..64296637feeb 100644
--- a/pkgs/by-name/pa/paper-gtk-theme/package.nix
+++ b/pkgs/by-name/pa/paper-gtk-theme/package.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation {
     substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
     homepage = "https://snwh.org/paper";
diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index 5e8d32b3c84b..a288dc9c9ce1 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       (stdenvNoCC.mkDerivation {
         name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
         inherit (finalAttrs) src;
-        preferLocalBuild = true;
+
         installPhase = "cp subprojects/packagefiles/wlroots/$name $out";
       })
     ];
diff --git a/pkgs/by-name/pu/purpur/package.nix b/pkgs/by-name/pu/purpur/package.nix
index 72ce9190bc43..9b535f98599b 100644
--- a/pkgs/by-name/pu/purpur/package.nix
+++ b/pkgs/by-name/pu/purpur/package.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  preferLocalBuild = true;
-
   installPhase = ''
     mkdir -p $out/bin $out/lib/minecraft
     cp -v $src $out/lib/minecraft/server.jar
diff --git a/pkgs/by-name/ro/rofi/package.nix b/pkgs/by-name/ro/rofi/package.nix
index 4b72f3f43f8d..9400e85e8e13 100644
--- a/pkgs/by-name/ro/rofi/package.nix
+++ b/pkgs/by-name/ro/rofi/package.nix
@@ -25,7 +25,6 @@ symlinkJoin {
   ];
   buildInputs = [ gdk-pixbuf ];
 
-  preferLocalBuild = true;
   passthru.unwrapped = rofi-unwrapped;
 
   dontWrapGApps = true;
diff --git a/pkgs/by-name/sc/schemacrawler/package.nix b/pkgs/by-name/sc/schemacrawler/package.nix
index db471c979688..3f15548424e0 100644
--- a/pkgs/by-name/sc/schemacrawler/package.nix
+++ b/pkgs/by-name/sc/schemacrawler/package.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Database schema discovery and comprehension tool";
     mainProgram = "schemacrawler";
diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index b4a01db9642f..17792959ef07 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -87,7 +87,7 @@ let
     stdenv.mkDerivation {
       name = "simutrans-${pakName}";
       dontUnpack = true;
-      preferLocalBuild = true;
+
       installPhase =
         let
           src = fetchurl { inherit url sha256; };
diff --git a/pkgs/by-name/su/sundtek/package.nix b/pkgs/by-name/su/sundtek/package.nix
index b560a975c0d9..b24c94eab15c 100644
--- a/pkgs/by-name/su/sundtek/package.nix
+++ b/pkgs/by-name/su/sundtek/package.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation {
       patchelf --set-rpath ${rpath} {} \;
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Sundtek MediaTV driver";
     maintainers = [ maintainers.simonvandel ];
diff --git a/pkgs/by-name/te/termonad/package.nix b/pkgs/by-name/te/termonad/package.nix
index 9e2d42042293..ec5d155f63e9 100644
--- a/pkgs/by-name/te/termonad/package.nix
+++ b/pkgs/by-name/te/termonad/package.nix
@@ -21,9 +21,6 @@ stdenv.mkDerivation {
       --set NIX_GHC "${termonadEnv}/bin/ghc"
   '';
 
-  # trivial derivation
-  preferLocalBuild = true;
-
   passthru.tests.test = nixosTests.terminal-emulators.termonad;
 
   meta = haskellPackages.termonad.meta // {
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index da9a204b6af7..1601731861a6 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -168,8 +168,6 @@ stdenv.mkDerivation rec {
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
   patchelfFlags = [ "--no-clobber-old-sections" ];
 
-  preferLocalBuild = true;
-
   desktopItems = [
     (makeDesktopItem {
       name = "torbrowser";
diff --git a/pkgs/by-name/va/vapoursynth/plugin-interface.nix b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
index f93b34218c91..70ad73940c7d 100644
--- a/pkgs/by-name/va/vapoursynth/plugin-interface.nix
+++ b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
@@ -39,7 +39,7 @@ let
     runCommandCC "libvapoursynth-nix-plugins${ext}"
       {
         executable = true;
-        preferLocalBuild = true;
+
         src = ''
           char const nixPluginDir[] = "${pluginsEnv}/lib/vapoursynth";
         '';
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 4d4bc0ea199d..1cf10e8a3629 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -60,7 +60,7 @@ let
 
       ln -s ${wechat}/opt/* $out/opt/
     '';
-    preferLocalBuild = true;
+
   };
 
   wechat-uos-runtime = with xorg; [
diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 9c7119cf87b5..53c14f560787 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -337,7 +337,7 @@ stdenv.mkDerivation (self: {
     runCommand "xdg-mime-test"
       {
         nativeBuildInputs = [ self.finalPackage ];
-        preferLocalBuild = true;
+
         xenias = lib.mapAttrsToList (hash: urls: fetchurl { inherit hash urls; }) {
           "sha256-SL95tM1AjOi7vDnCyT10s0tvQvc+ZSZBbkNOYXfbOy0=" = [
             "https://static1.e621.net/data/0e/76/0e7672980d48e48c2d1373eb2505db5a.png"
diff --git a/pkgs/by-name/xm/xmage/package.nix b/pkgs/by-name/xm/xmage/package.nix
index 5dfb04c6b195..d001ff94283c 100644
--- a/pkgs/by-name/xm/xmage/package.nix
+++ b/pkgs/by-name/xm/xmage/package.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-EeaUd81fqiPDqHiMP86E9gtdFi545PIBfCgb1i5Z5i0=";
   };
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [ unzrip ];
 
   sourceRoot = "source";
diff --git a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
index 6ad349d664dc..568b321d5644 100644
--- a/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
+++ b/pkgs/desktops/gnome/gdk-pixbuf-cache-builder.nix
@@ -20,20 +20,16 @@ in
 
 # Generate the cache file by running gdk-pixbuf-query-loaders for each
 # package and concatenating the results.
-runCommand "gdk-pixbuf-loaders.cache"
-  {
-    preferLocalBuild = true;
-  }
-  ''
-    (
-      for package in ${lib.escapeShellArgs loaderPackages}; do
-        module_dir="$package/${gdk-pixbuf.moduleDir}"
-        if [[ ! -d "$module_dir" ]]; then
-          echo "Error: gdkPixbufCacheBuilder: Passed package “''${package}” does not contain GdkPixbuf loaders in “${gdk-pixbuf.moduleDir}”." 1>&2
-          exit 1
-        fi
-        GDK_PIXBUF_MODULEDIR="$module_dir" \
-          ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
-      done
-    ) > "$out"
-  ''
+runCommand "gdk-pixbuf-loaders.cache" { } ''
+  (
+    for package in ${lib.escapeShellArgs loaderPackages}; do
+      module_dir="$package/${gdk-pixbuf.moduleDir}"
+      if [[ ! -d "$module_dir" ]]; then
+        echo "Error: gdkPixbufCacheBuilder: Passed package “''${package}” does not contain GdkPixbuf loaders in “${gdk-pixbuf.moduleDir}”." 1>&2
+        exit 1
+      fi
+      GDK_PIXBUF_MODULEDIR="$module_dir" \
+        ${stdenv.hostPlatform.emulator buildPackages} ${gdk-pixbuf.dev}/bin/gdk-pixbuf-query-loaders
+    done
+  ) > "$out"
+''
diff --git a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix b/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
index 3b64fc498ab1..59e2e82a56dc 100644
--- a/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
+++ b/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix
@@ -42,7 +42,7 @@ let
 
 in
 
-runCommand "gnome-gsettings-overrides" { preferLocalBuild = true; } ''
+runCommand "gnome-gsettings-overrides" { } ''
   data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
   schema_dir="$data_dir/glib-2.0/schemas"
   mkdir -p "$schema_dir"
diff --git a/pkgs/desktops/mate/caja/with-extensions.nix b/pkgs/desktops/mate/caja/with-extensions.nix
index 8fdcefb39736..d54a4e1c7830 100644
--- a/pkgs/desktops/mate/caja/with-extensions.nix
+++ b/pkgs/desktops/mate/caja/with-extensions.nix
@@ -35,8 +35,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix b/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
index 1945bf53103d..5cde599ea691 100644
--- a/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
+++ b/pkgs/desktops/mate/mate-gsettings-overrides/default.nix
@@ -12,7 +12,7 @@ let
     mate-wayland-session
   ];
 in
-runCommand "mate-gsettings-overrides" { preferLocalBuild = true; } ''
+runCommand "mate-gsettings-overrides" { } ''
   data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
   schema_dir="$data_dir/glib-2.0/schemas"
   mkdir -p "$schema_dir"
diff --git a/pkgs/desktops/mate/mate-panel/with-applets.nix b/pkgs/desktops/mate/mate-panel/with-applets.nix
index 3a1d464470ee..281527d1f59e 100644
--- a/pkgs/desktops/mate/mate-panel/with-applets.nix
+++ b/pkgs/desktops/mate/mate-panel/with-applets.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index c96c36b80e3d..f5c045c53989 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -45,8 +45,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
diff --git a/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix b/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
index 345ebfa20fb3..7e4a1f32200d 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
@@ -30,7 +30,7 @@ let
 in
 
 # TODO: Having https://github.com/NixOS/nixpkgs/issues/54150 would supersede this
-runCommand "elementary-gsettings-desktop-schemas" { preferLocalBuild = true; } ''
+runCommand "elementary-gsettings-desktop-schemas" { } ''
   data_dir="$out/share/gsettings-schemas/nixos-gsettings-overrides"
   schema_dir="$data_dir/glib-2.0/schemas"
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
index 94bd561691ea..a0a1276d8884 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation {
   dontConfigure = true;
   dontBuild = true;
 
-  preferLocalBuild = true;
-
   installPhase = ''
     mkdir -p $out
     for i in $(cat $pathsPath); do
diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index fa3228ecff28..f4bb012596e4 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -15,7 +15,7 @@ let
 in
 runCommand "llvm-binutils-${version}"
   {
-    preferLocalBuild = true;
+
     passthru = {
       isLLVM = true;
       inherit targetPrefix;
diff --git a/pkgs/development/compilers/mozart/binary.nix b/pkgs/development/compilers/mozart/binary.nix
index 12983124b0e4..9f415c7e5eb4 100644
--- a/pkgs/development/compilers/mozart/binary.nix
+++ b/pkgs/development/compilers/mozart/binary.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation {
   pname = "mozart-binary";
   inherit version;
 
-  preferLocalBuild = true;
-
   src =
     binaries.${stdenv.hostPlatform.system}
       or (throw "unsupported system: ${stdenv.hostPlatform.system}");
diff --git a/pkgs/development/compilers/rust/clippy-wrapper.nix b/pkgs/development/compilers/rust/clippy-wrapper.nix
index 623463a23a97..2126769800f4 100644
--- a/pkgs/development/compilers/rust/clippy-wrapper.nix
+++ b/pkgs/development/compilers/rust/clippy-wrapper.nix
@@ -8,7 +8,7 @@
 
 runCommand "${clippy-unwrapped.pname}-wrapper-${clippy-unwrapped.version}"
   {
-    preferLocalBuild = true;
+
     strictDeps = true;
     inherit (clippy-unwrapped) outputs;
 
diff --git a/pkgs/development/compilers/swift/swiftpm2nix/default.nix b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
index f0765cb79a0c..be5189210df4 100644
--- a/pkgs/development/compilers/swift/swiftpm2nix/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation {
       } \
   '';
 
-  preferLocalBuild = true;
-
   passthru = callPackage ./support.nix { };
 
   meta = {
diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
index 47e0a4086674..e63752cb4857 100644
--- a/pkgs/development/haskell-modules/generic-stack-builder.nix
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -61,8 +61,6 @@ stdenv.mkDerivation (
     # Fixes https://github.com/commercialhaskell/stack/issues/2358 krank:ignore-line
     LANG = "en_US.UTF-8";
 
-    preferLocalBuild = true;
-
     preConfigure = ''
       export STACK_ROOT=$NIX_BUILD_TOP/.stack
     '';
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index 7d2e3517f979..e863507a91c9 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -46,7 +46,6 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
 
   # compiling databases takes less time than copying the results
   # between machines.
-  preferLocalBuild = true;
 
   # we still allow substitutes because a database is relatively small and if it
   # is already built downloading is probably faster.  The substitution will only
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 69f378ef6c24..d484e879054d 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -175,7 +175,7 @@ let
     buildPackages.runCommand "cabal2nix-${name}"
       {
         nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
-        preferLocalBuild = true;
+
         LANG = "en_US.UTF-8";
         LOCALE_ARCHIVE = pkgs.lib.optionalString (
           buildPlatform.libc == "glibc"
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 9968ea355363..1828e7e92ce2 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -181,7 +181,7 @@ else
       $out/bin/${ghcCommand}-pkg check
     ''
     + postBuild;
-    preferLocalBuild = true;
+
     passthru = {
       inherit (ghc) version meta targetPrefix;
 
diff --git a/pkgs/development/interpreters/python/editable.nix b/pkgs/development/interpreters/python/editable.nix
index 2a492e54c301..e2d82e38af68 100644
--- a/pkgs/development/interpreters/python/editable.nix
+++ b/pkgs/development/interpreters/python/editable.nix
@@ -94,6 +94,6 @@ buildPythonPackage (
     nativeBuildInputs = (derivationArgs.nativeBuildInputs or [ ]) ++ [ tomli-w ];
     pyprojectContents = builtins.toJSON pyproject;
     passAsFile = [ "pyprojectContents" ];
-    preferLocalBuild = true;
+
   }
 )
diff --git a/pkgs/development/libraries/dbus/make-dbus-conf.nix b/pkgs/development/libraries/dbus/make-dbus-conf.nix
index b7363751b11b..29a112866228 100644
--- a/pkgs/development/libraries/dbus/make-dbus-conf.nix
+++ b/pkgs/development/libraries/dbus/make-dbus-conf.nix
@@ -17,7 +17,6 @@
 runCommand "dbus-1"
   {
     inherit serviceDirectories suidHelper apparmor;
-    preferLocalBuild = true;
 
     nativeBuildInputs = [
       libxslt.bin
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 80e7918ef246..6d555b7646a7 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -15,7 +15,7 @@ in
 
 runCommand "fc-cache"
   {
-    preferLocalBuild = true;
+
     passAsFile = [ "fontDirs" ];
     fontDirs = ''
       <!-- Font directories -->
diff --git a/pkgs/development/misc/msp430/newlib.nix b/pkgs/development/misc/msp430/newlib.nix
index 4cbe82383c42..10230dd818b5 100644
--- a/pkgs/development/misc/msp430/newlib.nix
+++ b/pkgs/development/misc/msp430/newlib.nix
@@ -10,8 +10,6 @@ stdenvNoCC.mkDerivation {
   inherit newlib;
   inherit msp430GccSupport;
 
-  preferLocalBuild = true;
-
   buildCommand = ''
     mkdir $out
     ${xorg.lndir}/bin/lndir -silent $newlib $out
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 33332ea8386d..0da2f8119e57 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -68,7 +68,7 @@ in
           stdenvNoCC.mkDerivation {
             name = "androidenv-repo-json";
             buildInputs = [ mkRepoRuby ];
-            preferLocalBuild = true;
+
             unpackPhase = "true";
             buildPhase = ''
               env ruby -e 'load "${./update.rb}"' -- ${lib.escapeShellArgs mkRepoRubyArguments} --input /dev/null --output repo.json
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
index 21d30bc45e84..3a8b6f1c3e94 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation (
     src = lib.flatten (map (package: package.archives) packages);
     inherit os arch;
     nativeBuildInputs = [ unzip ] ++ nativeBuildInputs;
-    preferLocalBuild = true;
 
     unpackPhase = ''
       runHook preUnpack
diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
index 31fce854c35f..6460e55fdb34 100644
--- a/pkgs/development/python-modules/unicodeit/default.nix
+++ b/pkgs/development/python-modules/unicodeit/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     runCommand "python3-unicodeit-test-entrypoint"
       {
         nativeBuildInputs = [ unicodeit ];
-        preferLocalBuild = true;
+
       }
       ''
         [[ "$(unicodeit "\BbbR")" = "ℝ" ]]
diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 49aaf425778f..9de2d1f8df8d 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -11,7 +11,6 @@
 
 runCommand (radian.name + "-wrapper")
   {
-    preferLocalBuild = true;
 
     buildInputs = [
       R
diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index 1ebc5bd2f4ea..8bb6d8db7917 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -12,7 +12,6 @@
 
 runCommand (rstudio.name + "-wrapper")
   {
-    preferLocalBuild = true;
 
     nativeBuildInputs = [ makeWrapper ];
     dontWrapQtApps = true;
diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
index 8383157717fc..b940e2b2c2d9 100644
--- a/pkgs/development/r-modules/wrapper.nix
+++ b/pkgs/development/r-modules/wrapper.nix
@@ -8,7 +8,6 @@
 }:
 symlinkJoin {
   name = R.name + "-wrapper";
-  preferLocalBuild = true;
 
   outputs = [
     "out"
diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 01770ce8c16b..4aef323dce37 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -111,23 +111,23 @@ let
     )
   );
 
-  gfx900 = runCommand "miopen-gfx900.kdb" { preferLocalBuild = true; } ''
+  gfx900 = runCommand "miopen-gfx900.kdb" { } ''
     ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/gfx900.kdb.bz2 > $out
   '';
 
-  gfx906 = runCommand "miopen-gfx906.kdb" { preferLocalBuild = true; } ''
+  gfx906 = runCommand "miopen-gfx906.kdb" { } ''
     ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/gfx906.kdb.bz2 > $out
   '';
 
-  gfx908 = runCommand "miopen-gfx908.kdb" { preferLocalBuild = true; } ''
+  gfx908 = runCommand "miopen-gfx908.kdb" { } ''
     ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/gfx908.kdb.bz2 > $out
   '';
 
-  gfx90a = runCommand "miopen-gfx90a.kdb" { preferLocalBuild = true; } ''
+  gfx90a = runCommand "miopen-gfx90a.kdb" { } ''
     ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/gfx90a.kdb.bz2 > $out
   '';
 
-  gfx1030 = runCommand "miopen-gfx1030.kdb" { preferLocalBuild = true; } ''
+  gfx1030 = runCommand "miopen-gfx1030.kdb" { } ''
     ${lbzip2}/bin/lbzip2 -ckd ${src}/src/kernels/gfx1030.kdb.bz2 > $out
   '';
 in
diff --git a/pkgs/development/tools/misc/chruby/default.nix b/pkgs/development/tools/misc/chruby/default.nix
index 279c1238f055..a7cba9ee95be 100644
--- a/pkgs/development/tools/misc/chruby/default.nix
+++ b/pkgs/development/tools/misc/chruby/default.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  rubiesEnv = runCommand "chruby-env" { preferLocalBuild = true; } ''
+  rubiesEnv = runCommand "chruby-env" { } ''
     mkdir $out
     ${lib.concatStrings (lib.mapAttrsToList (name: path: "ln -s ${path} $out/${name}\n") rubies)}
   '';
diff --git a/pkgs/development/web/grails/default.nix b/pkgs/development/web/grails/default.nix
index 3fb7833d3a96..5bac14074d14 100644
--- a/pkgs/development/web/grails/default.nix
+++ b/pkgs/development/web/grails/default.nix
@@ -49,8 +49,6 @@ stdenv.mkDerivation rec {
     sed -i -e '2iJAVA_HOME=${jdk.home}' "$out"/bin/grails
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Full stack, web application framework for the JVM";
     mainProgram = "grails";
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
index 8abe6f904479..07220a9f06f9 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/wrapper.nix
@@ -132,5 +132,4 @@ stdenv.mkDerivation {
       fi
     '';
 
-  preferLocalBuild = true;
 }
diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
index 6321e88d3dd6..8e8f0ec007a4 100644
--- a/pkgs/games/dwarf-fortress/wrapper/default.nix
+++ b/pkgs/games/dwarf-fortress/wrapper/default.nix
@@ -214,7 +214,7 @@ lib.throwIf (enableTWBT' && !enableDFHack) "dwarf-fortress: TWBT requires DFHack
 
     dontUnpack = true;
     dontBuild = true;
-    preferLocalBuild = true;
+
     installPhase = ''
       mkdir -p $out/bin
 
diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
index 211d6ab02f37..222254331ddf 100644
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ b/pkgs/games/minecraft-servers/derivation.nix
@@ -16,8 +16,6 @@ stdenv.mkDerivation {
 
   src = fetchurl { inherit url sha1; };
 
-  preferLocalBuild = true;
-
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
index e2d5755f9b0a..9a0b7b7aa8ee 100644
--- a/pkgs/games/papermc/derivation.nix
+++ b/pkgs/games/papermc/derivation.nix
@@ -41,7 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   dontUnpack = true;
-  preferLocalBuild = true;
 
   passthru = {
     updateScript = ./update.py;
diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
index cb215cd263af..56d68308bd3e 100644
--- a/pkgs/games/quake3/content/arena.nix
+++ b/pkgs/games/quake3/content/arena.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $src $out/baseq3/pak0.pk3
   '';
 
-  preferLocalBuild = true;
-
   meta = {
     description = "Quake 3 Arena content";
     longDescription = ''
diff --git a/pkgs/games/quake3/content/demo.nix b/pkgs/games/quake3/content/demo.nix
index 3edf3e76a6b1..63fc0928631d 100644
--- a/pkgs/games/quake3/content/demo.nix
+++ b/pkgs/games/quake3/content/demo.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation {
     cp demoq3/*.pk3 $out/baseq3
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Demo of Quake 3 Arena, a classic first-person shooter";
     longDescription = ''
diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
index ec07228f03d1..c626650c1865 100644
--- a/pkgs/games/quake3/content/hires.nix
+++ b/pkgs/games/quake3/content/hires.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm444 ${finalAttrs.ioquake3_mac}/extras/zpack-weapons.pk3 $out/baseq3/zpack-weapons.pk3
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Quake 3 high-resolution textures";
     license = licenses.cc0;
diff --git a/pkgs/games/quake3/content/pointrelease.nix b/pkgs/games/quake3/content/pointrelease.nix
index 6eb81e2bc7ce..138a2740d481 100644
--- a/pkgs/games/quake3/content/pointrelease.nix
+++ b/pkgs/games/quake3/content/pointrelease.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation {
     cp baseq3/*.pk3 $out/baseq3
   '';
 
-  preferLocalBuild = true;
-
   meta = with lib; {
     description = "Quake 3 Arena point release";
     license = licenses.unfreeRedistributable;
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4a81c1319463..9f34b084a7a2 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -173,7 +173,7 @@ optionalAttrs allowAliases aliases
               nativeBuildInputs = [ jq ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               jq . "$valuePath" > $out
@@ -196,7 +196,7 @@ optionalAttrs allowAliases aliases
               nativeBuildInputs = [ remarshal_0_17 ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               json2yaml "$valuePath" "$out"
@@ -219,7 +219,7 @@ optionalAttrs allowAliases aliases
               nativeBuildInputs = [ remarshal ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               json2yaml "$valuePath" "$out"
@@ -498,7 +498,7 @@ optionalAttrs allowAliases aliases
               nativeBuildInputs = [ remarshal ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               json2toml "$valuePath" "$out"
@@ -531,7 +531,7 @@ optionalAttrs allowAliases aliases
               nativeBuildInputs = [ json2cdn ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               json2cdn "$valuePath" > $out
@@ -767,7 +767,7 @@ optionalAttrs allowAliases aliases
             value = toConf value;
             passAsFile = [ "value" ];
             nativeBuildInputs = [ elixir ];
-            preferLocalBuild = true;
+
           }
           ''
             cp "$valuePath" "$out"
@@ -815,7 +815,7 @@ optionalAttrs allowAliases aliases
               indentType = if indentUsingTabs then "Tabs" else "Spaces";
               value = toLua { inherit asBindings multiline; } value;
               passAsFile = [ "value" ];
-              preferLocalBuild = true;
+
             }
             ''
               ${optionalString (!asBindings) ''
@@ -1000,7 +1000,7 @@ optionalAttrs allowAliases aliases
                 "value"
                 "pythonGen"
               ];
-              preferLocalBuild = true;
+
             }
             ''
               cat "$valuePath"
@@ -1048,7 +1048,7 @@ optionalAttrs allowAliases aliases
                   "value"
                   "pythonGen"
                 ];
-                preferLocalBuild = true;
+
               }
               ''
                 python3 "$pythonGenPath" > $out
diff --git a/pkgs/pkgs-lib/formats/hocon/default.nix b/pkgs/pkgs-lib/formats/hocon/default.nix
index 4adeaa14fd7b..660d74db0229 100644
--- a/pkgs/pkgs-lib/formats/hocon/default.nix
+++ b/pkgs/pkgs-lib/formats/hocon/default.nix
@@ -144,7 +144,6 @@ in
               inherit name;
 
               dontUnpack = true;
-              preferLocalBuild = true;
 
               json = builtins.toJSON value;
               passAsFile = [ "json" ];
diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
index c97e9b275d19..7c9c1244c06f 100644
--- a/pkgs/pkgs-lib/formats/java-properties/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/default.nix
@@ -99,7 +99,6 @@ in
             #    libraries, but we can't rely on this in
             #    general.
 
-            preferLocalBuild = true;
             passAsFile = [ "value" ];
             value = builtins.toJSON value;
             nativeBuildInputs = [
diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
index ab0cb6afd12d..3c317cec6a57 100644
--- a/pkgs/pkgs-lib/formats/libconfig/default.nix
+++ b/pkgs/pkgs-lib/formats/libconfig/default.nix
@@ -90,7 +90,6 @@ in
               inherit name;
 
               dontUnpack = true;
-              preferLocalBuild = true;
 
               json = builtins.toJSON value;
               passAsFile = [ "json" ];
diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index b4a828ab7346..bd13358635d4 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -166,7 +166,7 @@ let
           # used by policy.slice_randomize_psl()
           psl
         ];
-        preferLocalBuild = true;
+
         inherit (unwrapped) meta;
       }
       (
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..971cc044502a 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -367,7 +367,6 @@ rec {
 
         NIX_ENFORCE_NO_NATIVE = false;
 
-        preferLocalBuild = true;
         allowSubstitutes = false;
       });
     });
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index 86298a597a26..5354f2400181 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -21,7 +21,7 @@ let
         stdenv = stdenv';
         derivationArgs = {
           inherit codePath;
-          preferLocalBuild = true;
+
         }
         // env;
       }
diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
index 85a540fc3251..754e871b3355 100644
--- a/pkgs/tools/graphics/diagrams-builder/default.nix
+++ b/pkgs/tools/graphics/diagrams-builder/default.nix
@@ -57,7 +57,5 @@ stdenv.mkDerivation {
 
   buildCommand = lib.concatStringsSep "\n" (map exeWrapper allBackends);
 
-  # Will be faster to build the wrapper locally then to fetch it from a binary cache.
-  preferLocalBuild = true;
   meta = diagrams-builder.meta;
 }
diff --git a/pkgs/tools/nix/info/default.nix b/pkgs/tools/nix/info/default.nix
index 00e6821ce7bd..e76acdc48f08 100644
--- a/pkgs/tools/nix/info/default.nix
+++ b/pkgs/tools/nix/info/default.nix
@@ -52,8 +52,6 @@ stdenv.mkDerivation {
     cp ./nix-info $out/bin/nix-info
   '';
 
-  preferLocalBuild = true;
-
   meta = {
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 6cab4931bca7..9e4b0ff29071 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -47,8 +47,6 @@ let
           --set HOME /homeless-shelter
       '';
 
-      preferLocalBuild = true;
-
       meta = with lib; {
         description = "Script used to obtain source hashes for fetch${tool}";
         maintainers = with maintainers; [ bennofs ];
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index f0ed6b55dd36..2a7854f6bc45 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -49,7 +49,7 @@ let
         // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {
           binlore.out = (binlore.synthesize (getBin bins.${cmd}) providers.binlore);
         };
-        preferLocalBuild = true;
+
       }
       ''
         if ! [ -x ${bin} ]; then

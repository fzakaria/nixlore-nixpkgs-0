From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: switch mkDerivation packages to use finalAttrs
Date: Sat, 07 Feb 2026 11:12:36 +0000
Message-ID: <487918.patch.0c69f5b61712@nixpkgs.nixlore.dev>
In-Reply-To: <487918@nixpkgs.nixlore.dev>
References: <487918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487918/commits/0c69f5b617126c45f486d1cca8ddd91a59479cfb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

the following script was used to generate this:
```fish
#!/usr/bin/env fish

# nix shell .#nixfmt nixpkgs#{nixf-diagnose,ripgrep,sd}

set base (git rev-parse HEAD)

set scope pkgs/by-name
set builder mkDerivation

set files (rg --files-with-matches -F "$builder rec {" $scope | sort -u)

for file in $files
    echo $file
    sd -F "$builder rec {" "$builder (finalAttrs: {" $file
    # version
    sd -F 'version}' 'finalAttrs.version}' $file
    sd -F '${version' '${finalAttrs.version' $file
    sd -F '= version' '= finalAttrs.version' $file
    sd -F 'inherit version;' 'inherit (finalAttrs) version;' $file
    sd -F ' + version;' ' + finalAttrs.version;' $file
    sd 'replaceStrings (.*) version' 'replaceStrings $1 finalAttrs.version' $file
    sd -F 'splitVersion version' 'splitVersion finalAttrs.version' $file
    sd -F 'versionAtLeast version' 'versionAtLeast finalAttrs.version' $file
    sd 'versions\.([a-z]+) version' 'versions.$1 finalAttrs.version' $file
    # src
    sd -F 'src}' 'finalAttrs.src}' $file
    sd -F '${src' '${finalAttrs.src' $file
    sd -F '= src' '= finalAttrs.src' $file
    sd -F 'inherit src;' 'inherit (finalAttrs) src;' $file
    sd -F 'inherit (src' 'inherit (finalAttrs.src' $file
    # meta
    sd -F '${meta' '${finalAttrs.meta' $file
    sd -F '= meta' '= finalAttrs.meta' $file
    sd -F 'inherit (meta' 'inherit (finalAttrs.meta' $file
    # pname
    sd -F 'pname}' 'finalAttrs.pname}' $file
    sd -F '${pname' '${finalAttrs.pname' $file
    sd -F '= pname' '= finalAttrs.pname' $file
    # combinations
    sd -F 'inherit version src;' 'inherit (finalAttrs) version src;' $file
    sd -F 'inherit src version;' 'inherit (finalAttrs) src version;' $file
    sd -F 'inherit src cargoRoot;' 'inherit (finalAttrs) src cargoRoot;' $file
    sd -F 'inherit version pname;' 'inherit (finalAttrs) version pname;' $file
    sd -F 'inherit pname version;' 'inherit (finalAttrs) pname version;' $file
    sd -F 'inherit pname src version;' 'inherit (finalAttrs) pname src version;' $file
    sd -F 'inherit pname version src;' 'inherit (finalAttrs) pname version src;' $file
    sd -F 'inherit src pname version;' 'inherit (finalAttrs) src pname version;' $file
    sd -F 'inherit src version pname;' 'inherit (finalAttrs) src version pname;' $file
    sd -F 'inherit version pname src;' 'inherit (finalAttrs) version pname src;' $file
    sd -F 'inherit version src pname;' 'inherit (finalAttrs) version src pname;' $file
    # other
    sd -F 'makeLibraryPath buildInputs' 'makeLibraryPath finalAttrs.buildInputs' $file
    sd -F 'nativeBuildInputs}' 'finalAttrs.nativeBuildInputs}' $file
    sd -F 'buildInputs}' 'finalAttrs.buildInputs}' $file
    sd -F ' buildInputs;' ' finalAttrs.buildInputs;' $file
    sd -F 'buildInputs)}' 'finalAttrs.buildInputs)}' $file
    sd -F 'propagatedBuildInputs}' 'finalAttrs.propagatedBuildInputs}' $file
    sd -F ' propagatedBuildInputs;' ' finalAttrs.propagatedBuildInputs;' $file
    sd -F 'desktopItem}' 'finalAttrs.desktopItem}' $file
    sd -F 'meta.platforms}' 'finalAttrs.meta.platforms}' $file
    sd -F 'subdir}' 'finalAttrs.subdir}' $file
    sd -F 'runtimeLibs}' 'finalAttrs.runtimeLibs}' $file
    sd -F 'makePythonPath propagatedBuildInputs' 'makePythonPath finalAttrs.propagatedBuildInputs' $file
    sd -F 'libPath}' 'finalAttrs.libPath}' $file
    sd -F 'libraryPath}' 'finalAttrs.libraryPath}' $file
    sd -F 'src.rev}' 'finalAttrs.src.rev}' $file
    sd -F 'runtimeDependencies}' 'finalAttrs.runtimeDependencies}' $file
    sd -F 'runtimeDeps}' 'finalAttrs.runtimeDeps}' $file
    sd -F 'nativeRuntimeInputs}' 'finalAttrs.nativeRuntimeInputs}' $file
    sd -F 'doCheck)' 'finalAttrs.doCheck)' $file
    sd -F 'optional doCheck' 'optional finalAttrs.doCheck' $file
    sd -F 'if doCheck' 'if finalAttrs.doCheck' $file
    sd -F 'optionals doCheck' 'optionals finalAttrs.doCheck' $file
    sd -F '++ runtimeDependencies' '++ finalAttrs.runtimeDependencies' $file
    sd -F ' = passthru' ' = finalAttrs.passthru' $file
    # close finalAttrs lambda
    echo ')' >>$file
    # catch some errors early
    if ! nixfmt $file
        git restore $file
        continue
    end
    if ! nixf-diagnose -i sema-primop-overridden $file
        git restore $file
        continue
    end
end

set torestore (rg -F .finalAttrs --files-with-matches $scope)
if test (count $torestore) -gt 0
    git restore $torestore
end

# commit for faster eval times
git add pkgs
git commit --no-gpg-sign -m temp
set torestore

for file in $files
    # file hasn't changed
    if git diff --quiet $base $file
        continue
    end
    # try to eval the package to definitely catch all errors
    echo $file
    set pname (string split / $file -f 4)
    if ! nix eval .#$pname
        set torestore $torestore $file
    end
end

# restore files that don't eval
git reset --soft $base
git restore --staged .
if test (count $torestore) -gt 0
    git restore $torestore
end
```

after that some manual cleanup was done:
- restoring files that cause rebuilds
- restoring files that cause merge conflicts with staging
---
 pkgs/by-name/_0/_0xpropo/package.nix          |  10 +-
 pkgs/by-name/_0/_0xproto/package.nix          |   8 +-
 pkgs/by-name/_3/_3270font/package.nix         |   8 +-
 pkgs/by-name/aa/aapt/package.nix              |   8 +-
 pkgs/by-name/ab/abaddon/package.nix           |  14 +-
 pkgs/by-name/ae/aeolus-stops/package.nix      |  10 +-
 pkgs/by-name/ag/agdsn-zsh-config/package.nix  |   6 +-
 pkgs/by-name/ag/agi/package.nix               |  10 +-
 .../by-name/ag/agkozak-zsh-prompt/package.nix |   6 +-
 pkgs/by-name/al/alkalami/package.nix          |  10 +-
 .../by-name/al/alpine-make-rootfs/package.nix |   6 +-
 pkgs/by-name/al/altermime/package.nix         |   6 +-
 pkgs/by-name/am/amiri/package.nix             |  10 +-
 pkgs/by-name/an/anakron/package.nix           |   8 +-
 pkgs/by-name/an/analog/package.nix            |   8 +-
 pkgs/by-name/an/andika/package.nix            |   8 +-
 .../an/ankacoder-condensed/package.nix        |   6 +-
 pkgs/by-name/an/ankacoder/package.nix         |   6 +-
 pkgs/by-name/an/annapurna-sil/package.nix     |   8 +-
 pkgs/by-name/an/anonymousPro/package.nix      |   8 +-
 pkgs/by-name/ap/appstream-glib/package.nix    |   8 +-
 pkgs/by-name/ar/arachne-pnr/package.nix       |   6 +-
 pkgs/by-name/ar/arc-icon-theme/package.nix    |   6 +-
 pkgs/by-name/ar/argyllcms/package.nix         |  10 +-
 pkgs/by-name/ar/arkpandora_ttf/package.nix    |  10 +-
 pkgs/by-name/ar/arphic-ukai/package.nix       |   6 +-
 pkgs/by-name/ar/arphic-uming/package.nix      |   6 +-
 pkgs/by-name/at/at-spi2-core/package.nix      |   6 +-
 pkgs/by-name/at/atasm/package.nix             |  14 +-
 pkgs/by-name/au/audacious-bare/package.nix    |   6 +-
 pkgs/by-name/au/audacious-plugins/package.nix |   6 +-
 pkgs/by-name/au/aurulent-sans/package.nix     |   6 +-
 pkgs/by-name/b6/b612/package.nix              |   6 +-
 pkgs/by-name/ba/baekmuk-ttf/package.nix       |   8 +-
 pkgs/by-name/ba/bakoma_ttf/package.nix        |   6 +-
 pkgs/by-name/ba/barlow/package.nix            |   6 +-
 pkgs/by-name/ba/bazarr/package.nix            |  16 +-
 pkgs/by-name/bb/bbin/package.nix              |   6 +-
 pkgs/by-name/be/beedii/package.nix            |   8 +-
 pkgs/by-name/be/behdad-fonts/package.nix      |   6 +-
 pkgs/by-name/bf/bftpd/package.nix             |  10 +-
 .../bi/bibata-cursors-translucent/package.nix |   6 +-
 pkgs/by-name/bi/bibata-cursors/package.nix    |   8 +-
 pkgs/by-name/bl/blesh/package.nix             |   6 +-
 pkgs/by-name/bl/bluemap/package.nix           |   6 +-
 pkgs/by-name/bo/boinc/package.nix             |   8 +-
 pkgs/by-name/bo/bootiso/package.nix           |   6 +-
 pkgs/by-name/br/brlcad/package.nix            |   8 +-
 pkgs/by-name/bt/btrfs-snap/package.nix        |   6 +-
 pkgs/by-name/bu/bully/package.nix             |  10 +-
 pkgs/by-name/c-/c-ares/package.nix            |  10 +-
 pkgs/by-name/ca/cabin/package.nix             |   6 +-
 pkgs/by-name/ca/caladea/package.nix           |   6 +-
 pkgs/by-name/ca/camunda-modeler/package.nix   |  28 +--
 pkgs/by-name/ca/cantarell-fonts/package.nix   |   8 +-
 .../ca/capitaine-cursors-themed/package.nix   |   6 +-
 pkgs/by-name/ca/capitaine-cursors/package.nix |   6 +-
 pkgs/by-name/ca/capnproto/package.nix         |   6 +-
 pkgs/by-name/ca/carlito/package.nix           |   6 +-
 pkgs/by-name/ca/catch2_3/package.nix          |  12 +-
 pkgs/by-name/cb/cbftp/package.nix             |   8 +-
 pkgs/by-name/cb/cbrowser/package.nix          |  12 +-
 pkgs/by-name/cc/cc65/package.nix              |   6 +-
 pkgs/by-name/cc/ccsymbols/package.nix         |   8 +-
 pkgs/by-name/cc/cctag/package.nix             |   8 +-
 pkgs/by-name/cf/cfdg/package.nix              |  10 +-
 pkgs/by-name/ch/charis-sil/package.nix        |   8 +-
 pkgs/by-name/ch/checkstyle/package.nix        |   8 +-
 pkgs/by-name/cl/cl/package.nix                |   8 +-
 pkgs/by-name/cl/cldr-annotations/package.nix  |   6 +-
 pkgs/by-name/cl/cln/package.nix               |   6 +-
 pkgs/by-name/cl/cloudlog/package.nix          |   6 +-
 pkgs/by-name/cl/clutter-gst/package.nix       |   8 +-
 pkgs/by-name/cm/cm_unicode/package.nix        |   8 +-
 pkgs/by-name/cn/cns11643-kai/package.nix      |   6 +-
 pkgs/by-name/cn/cnstrokeorder/package.nix     |   8 +-
 pkgs/by-name/co/cogl/package.nix              |   8 +-
 pkgs/by-name/co/colorless/package.nix         |   6 +-
 pkgs/by-name/co/comic-neue/package.nix        |   8 +-
 pkgs/by-name/co/comic-relief/package.nix      |   8 +-
 pkgs/by-name/co/complete-alias/package.nix    |   6 +-
 pkgs/by-name/co/contrast/package.nix          |   8 +-
 pkgs/by-name/co/copyright-update/package.nix  |   8 +-
 pkgs/by-name/co/courier-prime/package.nix     |   6 +-
 pkgs/by-name/co/cozette/package.nix           |  10 +-
 pkgs/by-name/cp/cpp-netlib/package.nix        |   6 +-
 pkgs/by-name/cp/cppreference-doc/package.nix  |   8 +-
 pkgs/by-name/cr/crimson/package.nix           |   6 +-
 pkgs/by-name/cr/cryfs/package.nix             |  10 +-
 pkgs/by-name/cs/csmith/package.nix            |  10 +-
 pkgs/by-name/cu/culmus/package.nix            |   6 +-
 pkgs/by-name/cu/curie/package.nix             |   6 +-
 pkgs/by-name/cy/cyrus_sasl/package.nix        |  10 +-
 pkgs/by-name/d-/d-seams/package.nix           |   6 +-
 pkgs/by-name/d2/d2coding/package.nix          |   6 +-
 pkgs/by-name/db/dblatex/package.nix           |   6 +-
 pkgs/by-name/db/dbqn/package.nix              |   6 +-
 pkgs/by-name/db/dbus_cplusplus/package.nix    |   6 +-
 pkgs/by-name/dd/ddnet/package.nix             |   8 +-
 pkgs/by-name/dd/ddrescueview/package.nix      |  10 +-
 pkgs/by-name/de/delfin/package.nix            |   8 +-
 .../by-name/de/descent3-unwrapped/package.nix |  10 +-
 pkgs/by-name/dg/dgen-sdl/package.nix          |   5 +-
 pkgs/by-name/di/di/package.nix                |   6 +-
 pkgs/by-name/di/diebahn/package.nix           |  10 +-
 pkgs/by-name/di/dinish/package.nix            |   8 +-
 pkgs/by-name/di/discocss/package.nix          |   8 +-
 pkgs/by-name/di/discord-sh/package.nix        |   6 +-
 pkgs/by-name/dl/dlib/package.nix              |   6 +-
 pkgs/by-name/dm/dm-sans/package.nix           |   6 +-
 pkgs/by-name/do/doas-sudo-shim/package.nix    |   8 +-
 pkgs/by-name/do/dosis/package.nix             |   6 +-
 pkgs/by-name/do/doulos-sil/package.nix        |   8 +-
 pkgs/by-name/dr/drumgizmo/package.nix         |   6 +-
 pkgs/by-name/e2/e2fsprogs/package.nix         |  12 +-
 pkgs/by-name/ea/easytag/package.nix           |   8 +-
 pkgs/by-name/eb/ebook2cw/package.nix          |   6 +-
 pkgs/by-name/ec/eccodes/package.nix           |   6 +-
 pkgs/by-name/ec/eclipse-mat/package.nix       |  10 +-
 pkgs/by-name/ed/edwin/package.nix             |   6 +-
 .../em/emacs-all-the-icons-fonts/package.nix  |   6 +-
 pkgs/by-name/em/emblem/package.nix            |   8 +-
 .../em/emuflight-configurator/package.nix     |  20 +--
 pkgs/by-name/en/encode-sans/package.nix       |   6 +-
 pkgs/by-name/er/er-patcher/package.nix        |   8 +-
 pkgs/by-name/ew/eweb/package.nix              |  10 +-
 pkgs/by-name/ez/ezra-sil/package.nix          |   8 +-
 pkgs/by-name/fa/faba-icon-theme/package.nix   |   6 +-
 pkgs/by-name/fa/facedetect/package.nix        |   8 +-
 .../fa/fantasque-sans-mono/package.nix        |   8 +-
 pkgs/by-name/fe/fet-sh/package.nix            |   6 +-
 pkgs/by-name/fi/fira-go/package.nix           |   6 +-
 pkgs/by-name/fi/fira-mono/package.nix         |   6 +-
 pkgs/by-name/fi/fira-sans/package.nix         |   6 +-
 pkgs/by-name/fi/firmware-manager/package.nix  |   8 +-
 .../by-name/fi/fixedsys-excelsior/package.nix |   6 +-
 pkgs/by-name/fl/flatbuffers/package.nix       |   8 +-
 pkgs/by-name/fl/flatbuffers_23/package.nix    |   8 +-
 pkgs/by-name/fl/flink/package.nix             |   6 +-
 pkgs/by-name/fl/flix/package.nix              |   6 +-
 pkgs/by-name/fl/flrig/package.nix             |   6 +-
 pkgs/by-name/fl/fluxbox/package.nix           |   5 +-
 pkgs/by-name/fo/footage/package.nix           |   8 +-
 pkgs/by-name/fr/fragments/package.nix         |   8 +-
 pkgs/by-name/fr/fraunces/package.nix          |   6 +-
 pkgs/by-name/fr/freedroid/package.nix         |  12 +-
 pkgs/by-name/fr/freefont_ttf/package.nix      |   6 +-
 pkgs/by-name/fr/freeradius/package.nix        |   5 +-
 pkgs/by-name/fs/fsatrace/package.nix          |   6 +-
 pkgs/by-name/fs/fsv/package.nix               |   6 +-
 pkgs/by-name/fu/fuseiso/package.nix           |  16 +-
 pkgs/by-name/fz/fzf-git-sh/package.nix        |  16 +-
 pkgs/by-name/ga/galatia-sil/package.nix       |   8 +-
 pkgs/by-name/ga/gandom-fonts/package.nix      |   6 +-
 pkgs/by-name/ga/garamond-libre/package.nix    |   6 +-
 .../by-name/ge/gentium-book-basic/package.nix |   8 +-
 pkgs/by-name/ge/getoptions/package.nix        |   6 +-
 pkgs/by-name/ge/gexiv2/package.nix            |   8 +-
 pkgs/by-name/gh/gh-contribs/package.nix       |   6 +-
 pkgs/by-name/gi/giph/package.nix              |   6 +-
 .../gi/git-annex-remote-rclone/package.nix    |   6 +-
 pkgs/by-name/gi/git-identity/package.nix      |   6 +-
 pkgs/by-name/gl/glade/package.nix             |   8 +-
 pkgs/by-name/gl/gle/package.nix               |   6 +-
 .../by-name/gl/glide-media-player/package.nix |   8 +-
 pkgs/by-name/gl/glpk/package.nix              |   8 +-
 pkgs/by-name/gl/glucose/package.nix           |  14 +-
 pkgs/by-name/gn/gnome-menus/package.nix       |   8 +-
 .../by-name/gn/gnome-multi-writer/package.nix |   8 +-
 pkgs/by-name/gn/gnome-photos/package.nix      |   8 +-
 pkgs/by-name/gn/gnome-pomodoro/package.nix    |  10 +-
 .../by-name/gn/gnome-themes-extra/package.nix |   8 +-
 .../gn/gnome-video-effects/package.nix        |   8 +-
 pkgs/by-name/gn/gnote/package.nix             |   8 +-
 pkgs/by-name/gn/gnubg/package.nix             |  14 +-
 pkgs/by-name/go/gob2/package.nix              |   8 +-
 pkgs/by-name/go/goocanvasmm2/package.nix      |   8 +-
 .../by-name/go/google-java-format/package.nix |  16 +-
 pkgs/by-name/gr/grilo-plugins/package.nix     |   8 +-
 .../gs/gsettings-desktop-schemas/package.nix  |   8 +-
 pkgs/by-name/gs/gsound/package.nix            |   8 +-
 pkgs/by-name/gs/gspell/package.nix            |   8 +-
 pkgs/by-name/gt/gtkspellmm/package.nix        |   7 +-
 pkgs/by-name/gt/gtranslator/package.nix       |   8 +-
 pkgs/by-name/gu/gupnp-dlna/package.nix        |   8 +-
 pkgs/by-name/gu/gusb/package.nix              |   8 +-
 pkgs/by-name/gy/gyre-fonts/package.nix        |   6 +-
 pkgs/by-name/ha/hack-font/package.nix         |   6 +-
 pkgs/by-name/ha/hackneyed/package.nix         |   6 +-
 pkgs/by-name/ha/hanazono/package.nix          |   6 +-
 pkgs/by-name/ha/hasklig/package.nix           |   6 +-
 pkgs/by-name/hd/hdrop/package.nix             |   8 +-
 .../he/headset-charge-indicator/package.nix   |  10 +-
 pkgs/by-name/he/health/package.nix            |   8 +-
 pkgs/by-name/he/helvum/package.nix            |   8 +-
 pkgs/by-name/he/hermit/package.nix            |   6 +-
 pkgs/by-name/ht/htmlunit-driver/package.nix   |   8 +-
 pkgs/by-name/ht/http2tcp/package.nix          |  10 +-
 pkgs/by-name/ht/https-dns-proxy/package.nix   |  10 +-
 .../hu/humanity-icon-theme/package.nix        |   6 +-
 pkgs/by-name/hy/hyperscrypt-font/package.nix  |   6 +-
 pkgs/by-name/i-/i-dot-ming/package.nix        |   8 +-
 pkgs/by-name/ia/iana-etc/package.nix          |   6 +-
 pkgs/by-name/ic/iconpack-jade/package.nix     |   6 +-
 pkgs/by-name/ic/iconpack-obsidian/package.nix |   6 +-
 pkgs/by-name/in/inav-configurator/package.nix |  14 +-
 pkgs/by-name/in/inconsolata-lgc/package.nix   |   6 +-
 pkgs/by-name/in/incron/package.nix            |   6 +-
 .../in/indicator-application-gtk3/package.nix |   8 +-
 pkgs/by-name/in/inetutils/package.nix         |   6 +-
 pkgs/by-name/in/inflow/package.nix            |   8 +-
 pkgs/by-name/in/inriafonts/package.nix        |   6 +-
 .../in/intel2200BGFirmware/package.nix        |   6 +-
 pkgs/by-name/in/inter/package.nix             |   6 +-
 pkgs/by-name/in/intercal/package.nix          |   5 +-
 pkgs/by-name/ip/iplan/package.nix             |   8 +-
 pkgs/by-name/ip/iproute2/package.nix          |   8 +-
 pkgs/by-name/iw/iwona/package.nix             |   8 +-
 pkgs/by-name/ja/jama/package.nix              |   6 +-
 pkgs/by-name/jb/jbang/package.nix             |   8 +-
 pkgs/by-name/je/jed/package.nix               |   5 +-
 pkgs/by-name/je/jetbrains-mono/package.nix    |   8 +-
 pkgs/by-name/jf/jflex/package.nix             |   8 +-
 pkgs/by-name/jh/jhead/package.nix             |  10 +-
 pkgs/by-name/ji/jigmo/package.nix             |   6 +-
 pkgs/by-name/jo/jost/package.nix              |   6 +-
 pkgs/by-name/jr/jreleaser-cli/package.nix     |  12 +-
 pkgs/by-name/js/json-glib/package.nix         |   8 +-
 pkgs/by-name/js/jsonrpc-glib/package.nix      |   8 +-
 pkgs/by-name/ju/julia-mono/package.nix        |   6 +-
 pkgs/by-name/ju/jumpapp/package.nix           |   8 +-
 pkgs/by-name/ju/junest/package.nix            |   8 +-
 pkgs/by-name/ju/junicode/package.nix          |   8 +-
 pkgs/by-name/ju/jupp/package.nix              |  10 +-
 pkgs/by-name/ka/kacst/package.nix             |   6 +-
 pkgs/by-name/ka/karate/package.nix            |   8 +-
 pkgs/by-name/ka/katago/package.nix            |   6 +-
 pkgs/by-name/ke/kexec-tools/package.nix       |   8 +-
 pkgs/by-name/kh/khmeros/package.nix           |   6 +-
 pkgs/by-name/ko/komga/package.nix             |   6 +-
 pkgs/by-name/ko/kooha/package.nix             |   8 +-
 pkgs/by-name/ko/kora-icon-theme/package.nix   |   6 +-
 pkgs/by-name/ko/koruri/package.nix            |   6 +-
 .../by-name/ku/kubectl-node-shell/package.nix |   6 +-
 pkgs/by-name/la/lao/package.nix               |   6 +-
 pkgs/by-name/la/last-resort/package.nix       |   6 +-
 pkgs/by-name/la/lavanda-gtk-theme/package.nix |   6 +-
 pkgs/by-name/lc/lcms2/package.nix             |   6 +-
 pkgs/by-name/lf/lftp/package.nix              |   8 +-
 pkgs/by-name/lg/lgpio/package.nix             |   6 +-
 pkgs/by-name/li/libctb/package.nix            |   8 +-
 pkgs/by-name/li/libdatrie/package.nix         |   6 +-
 pkgs/by-name/li/libdazzle/package.nix         |   8 +-
 pkgs/by-name/li/libdmapsharing/package.nix    |   6 +-
 pkgs/by-name/li/liberastika/package.nix       |   6 +-
 .../li/liberation-sans-narrow/package.nix     |   8 +-
 pkgs/by-name/li/libertinus/package.nix        |   6 +-
 pkgs/by-name/li/libfsm/package.nix            |   6 +-
 pkgs/by-name/li/libgdamm/package.nix          |   8 +-
 pkgs/by-name/li/libgepub/package.nix          |   8 +-
 pkgs/by-name/li/libgig/package.nix            |   6 +-
 pkgs/by-name/li/libgmpris/package.nix         |  12 +-
 .../li/libgnome-games-support_2_0/package.nix |   8 +-
 pkgs/by-name/li/libgnomekbd/package.nix       |   8 +-
 pkgs/by-name/li/libgovirt/package.nix         |   8 +-
 .../li/libguestfs-appliance/package.nix       |   6 +-
 pkgs/by-name/li/libgweather/package.nix       |   8 +-
 pkgs/by-name/li/libgxps/package.nix           |   8 +-
 pkgs/by-name/li/libhwy/package.nix            |   8 +-
 pkgs/by-name/li/libmaxminddb/package.nix      |   8 +-
 pkgs/by-name/li/libnotify/package.nix         |   8 +-
 pkgs/by-name/li/libp11/package.nix            |   6 +-
 pkgs/by-name/li/libpointmatcher/package.nix   |  10 +-
 pkgs/by-name/li/libpwquality/package.nix      |   6 +-
 pkgs/by-name/li/libre-baskerville/package.nix |   6 +-
 pkgs/by-name/li/libre-bodoni/package.nix      |   6 +-
 pkgs/by-name/li/libre-caslon/package.nix      |  16 +-
 pkgs/by-name/li/libre-franklin/package.nix    |   6 +-
 .../by-name/li/libretro-core-info/package.nix |   6 +-
 pkgs/by-name/li/librseq/package.nix           |   6 +-
 pkgs/by-name/li/libvirt/package.nix           |  12 +-
 pkgs/by-name/li/libwbxml/package.nix          |   6 +-
 pkgs/by-name/li/libxklavier/package.nix       |   6 +-
 pkgs/by-name/li/liferea/package.nix           |   8 +-
 .../li/lightdm-tiny-greeter/package.nix       |  10 +-
 pkgs/by-name/li/lilex/package.nix             |   6 +-
 pkgs/by-name/li/lilv/package.nix              |   6 +-
 pkgs/by-name/li/linux-firmware/package.nix    |   6 +-
 pkgs/by-name/li/listadmin/package.nix         |   6 +-
 pkgs/by-name/lk/lklug-sinhala/package.nix     |   6 +-
 pkgs/by-name/lm/lmdb/package.nix              |  12 +-
 pkgs/by-name/lm/lmmath/package.nix            |   8 +-
 pkgs/by-name/lm/lmodern/package.nix           |   6 +-
 pkgs/by-name/lo/lowdown/package.nix           |   6 +-
 pkgs/by-name/lt/ltex-ls-plus/package.nix      |   6 +-
 pkgs/by-name/lt/ltex-ls/package.nix           |   6 +-
 pkgs/by-name/lt/lttng-tools/package.nix       |   6 +-
 pkgs/by-name/lu/luabridge/package.nix         |   8 +-
 pkgs/by-name/lu/lucenepp/package.nix          |   8 +-
 pkgs/by-name/lv/lvmsync/package.nix           |   8 +-
 pkgs/by-name/lx/lxgw-fusionkai/package.nix    |   6 +-
 pkgs/by-name/lx/lxgw-neoxihei/package.nix     |   6 +-
 pkgs/by-name/lx/lxgw-wenkai-tc/package.nix    |   6 +-
 pkgs/by-name/lx/lxgw-wenkai/package.nix       |   6 +-
 pkgs/by-name/ma/marathi-cursive/package.nix   |   8 +-
 pkgs/by-name/ma/marst/package.nix             |   8 +-
 pkgs/by-name/ma/martian-mono/package.nix      |   8 +-
 pkgs/by-name/ma/marwaita/package.nix          |   6 +-
 .../ma/material-design-icons/package.nix      |   6 +-
 pkgs/by-name/me/mediawiki/package.nix         |   6 +-
 pkgs/by-name/me/merriweather-sans/package.nix |  10 +-
 pkgs/by-name/me/merriweather/package.nix      |  12 +-
 pkgs/by-name/mi/minimodem/package.nix         |   6 +-
 pkgs/by-name/mi/minissdpd/package.nix         |   8 +-
 pkgs/by-name/mi/mint-themes/package.nix       |   6 +-
 pkgs/by-name/mi/mint-x-icons/package.nix      |   6 +-
 pkgs/by-name/mi/mint-y-icons/package.nix      |   6 +-
 pkgs/by-name/mm/mm-common/package.nix         |   8 +-
 pkgs/by-name/mn/mno16/package.nix             |   6 +-
 .../package.nix                               |  10 +-
 pkgs/by-name/mo/monero-cli/package.nix        |   6 +-
 pkgs/by-name/mo/monero-gui/package.nix        |  10 +-
 pkgs/by-name/mo/mononoki/package.nix          |   6 +-
 pkgs/by-name/mo/mousai/package.nix            |   8 +-
 pkgs/by-name/mo/mousetweaks/package.nix       |   8 +-
 pkgs/by-name/mp/mp3gain/package.nix           |   8 +-
 pkgs/by-name/mp/mpfr/package.nix              |  10 +-
 .../mp/mpv-shim-default-shaders/package.nix   |  10 +-
 pkgs/by-name/mp/mpv/scripts/vr-reversal.nix   |   6 +-
 pkgs/by-name/ms/msitools/package.nix          |   8 +-
 pkgs/by-name/ms/mslink/package.nix            |   6 +-
 pkgs/by-name/ms/msr/package.nix               |   8 +-
 pkgs/by-name/mu/muscle/package.nix            |   8 +-
 pkgs/by-name/mu/mutt-wizard/package.nix       |   6 +-
 pkgs/by-name/mu/mutt/package.nix              |   8 +-
 pkgs/by-name/na/nahid-fonts/package.nix       |   6 +-
 pkgs/by-name/na/nano/package.nix              |  12 +-
 pkgs/by-name/na/nanorc/package.nix            |  12 +-
 .../na/nanum-gothic-coding/package.nix        |   6 +-
 pkgs/by-name/na/nanum/package.nix             |   6 +-
 .../na/nasin-nanpa-helvetica/package.nix      |   6 +-
 pkgs/by-name/na/nasin-nanpa-ucsur/package.nix |   6 +-
 pkgs/by-name/na/nasin-nanpa/package.nix       |   6 +-
 .../na/national-park-typeface/package.nix     |   6 +-
 pkgs/by-name/ne/neon/package.nix              |   8 +-
 pkgs/by-name/ne/netselect/package.nix         |   6 +-
 .../ne/networkmanager-fortisslvpn/package.nix |  10 +-
 .../ne/networkmanager-l2tp/package.nix        |   8 +-
 .../ne/networkmanager-openconnect/package.nix |   8 +-
 .../ne/networkmanager-sstp/package.nix        |  10 +-
 .../ne/networkmanager-vpnc/package.nix        |   8 +-
 .../ne/networkmanagerapplet/package.nix       |   8 +-
 pkgs/by-name/ni/nika-fonts/package.nix        |   6 +-
 pkgs/by-name/ni/nix-tour/package.nix          |   6 +-
 .../no/nordzy-cursor-theme/package.nix        |   6 +-
 pkgs/by-name/no/nordzy-icon-theme/package.nix |   6 +-
 pkgs/by-name/no/norwester-font/package.nix    |   6 +-
 pkgs/by-name/no/notify-client/package.nix     |   8 +-
 .../no/noto-fonts-cjk-sans/package.nix        |   6 +-
 .../no/noto-fonts-cjk-serif/package.nix       |   6 +-
 .../no/noto-fonts-color-emoji/package.nix     |   6 +-
 .../no/noto-fonts-emoji-blob-bin/package.nix  |   6 +-
 pkgs/by-name/no/notonoto-35/package.nix       |   6 +-
 pkgs/by-name/no/notonoto-console/package.nix  |   6 +-
 pkgs/by-name/no/notonoto-hs-35/package.nix    |   6 +-
 .../no/notonoto-hs-console/package.nix        |   6 +-
 pkgs/by-name/no/notonoto-hs/package.nix       |   6 +-
 pkgs/by-name/no/notonoto/package.nix          |   6 +-
 .../by-name/nu/numix-cursor-theme/package.nix |   6 +-
 .../nu/numix-icon-theme-circle/package.nix    |   6 +-
 .../nu/numix-icon-theme-square/package.nix    |   6 +-
 pkgs/by-name/nu/nuweb/package.nix             |   9 +-
 pkgs/by-name/of/office-code-pro/package.nix   |   8 +-
 pkgs/by-name/oh/oh-my-zsh/package.nix         |   6 +-
 pkgs/by-name/oi/oil-buku/package.nix          |   6 +-
 pkgs/by-name/ol/oldsindhi/package.nix         |   8 +-
 pkgs/by-name/ol/oldstandard/package.nix       |   8 +-
 pkgs/by-name/om/ombi/package.nix              |  14 +-
 pkgs/by-name/op/open-fonts/package.nix        |   6 +-
 pkgs/by-name/op/openboardview/package.nix     |   8 +-
 pkgs/by-name/op/opengrok/package.nix          |   8 +-
 pkgs/by-name/op/openscad-unstable/package.nix |   8 +-
 pkgs/by-name/op/openscad/package.nix          |  10 +-
 .../or/oranchelo-icon-theme/package.nix       |   6 +-
 pkgs/by-name/os/osquery/package.nix           |   6 +-
 pkgs/by-name/ov/overpass/package.nix          |   8 +-
 pkgs/by-name/pa/paleta/package.nix            |   8 +-
 pkgs/by-name/pa/parastoo-fonts/package.nix    |   6 +-
 pkgs/by-name/pa/pari/package.nix              |   8 +-
 pkgs/by-name/pf/pfetch/package.nix            |   8 +-
 pkgs/by-name/pg/pg_checksums/package.nix      |   6 +-
 pkgs/by-name/ph/phinger-cursors/package.nix   |   6 +-
 pkgs/by-name/ph/phodav/package.nix            |   8 +-
 pkgs/by-name/pi/pigpio/package.nix            |   6 +-
 pkgs/by-name/pi/pika-backup/package.nix       |  10 +-
 pkgs/by-name/pi/pikopixel/package.nix         |   8 +-
 pkgs/by-name/pi/pixel-code/package.nix        |   6 +-
 pkgs/by-name/pk/pkcs11helper/package.nix      |   6 +-
 pkgs/by-name/pl/plm/package.nix               |   8 +-
 .../pl/plymouth-blahaj-theme/package.nix      |   6 +-
 pkgs/by-name/po/podget/package.nix            |   6 +-
 pkgs/by-name/po/pokemonsay/package.nix        |   6 +-
 pkgs/by-name/po/pop-icon-theme/package.nix    |   6 +-
 pkgs/by-name/po/popcorntime/package.nix       |  18 +-
 pkgs/by-name/po/poppins/package.nix           |   6 +-
 .../po/powershell-editor-services/package.nix |   8 +-
 pkgs/by-name/pr/premid/package.nix            |  24 +--
 .../pr/programmer-calculator/package.nix      |   6 +-
 pkgs/by-name/pr/proteus/package.nix           |   8 +-
 pkgs/by-name/ps/ps3netsrv/package.nix         |  10 +-
 pkgs/by-name/ps/pslib/package.nix             |  12 +-
 pkgs/by-name/ps/psol/package.nix              |   6 +-
 pkgs/by-name/ps/pspp/package.nix              |  11 +-
 pkgs/by-name/ps/psql2csv/package.nix          |   6 +-
 pkgs/by-name/ps/pstree/package.nix            |  14 +-
 pkgs/by-name/pu/public-sans/package.nix       |   8 +-
 pkgs/by-name/pw/pws/package.nix               |   6 +-
 pkgs/by-name/qu/quattrocento-sans/package.nix |   8 +-
 pkgs/by-name/qu/quattrocento/package.nix      |   8 +-
 pkgs/by-name/qu/quill-qr/package.nix          |   6 +-
 pkgs/by-name/ra/rapidxml/package.nix          |  10 +-
 pkgs/by-name/ra/rars/package.nix              |  10 +-
 pkgs/by-name/re/read-it-later/package.nix     |  10 +-
 pkgs/by-name/re/readarr/package.nix           |  12 +-
 pkgs/by-name/re/reckon/package.nix            |  10 +-
 pkgs/by-name/re/recursive/package.nix         |   6 +-
 .../re/redhat-official-fonts/package.nix      |   6 +-
 .../retroarch-joypad-autoconfig/package.nix   |   6 +-
 pkgs/by-name/re/retry/package.nix             |   6 +-
 pkgs/by-name/rh/rhodium-libre/package.nix     |   6 +-
 pkgs/by-name/rh/rhythmbox/package.nix         |   8 +-
 pkgs/by-name/rm/rmtrash/package.nix           |   6 +-
 pkgs/by-name/rn/rnote/package.nix             |  10 +-
 pkgs/by-name/ro/roboto-flex/package.nix       |   6 +-
 pkgs/by-name/ro/roboto-serif/package.nix      |   6 +-
 pkgs/by-name/ro/romdirfs/package.nix          |   6 +-
 .../ro/rose-pine-gtk-theme/package.nix        |   6 +-
 pkgs/by-name/ro/rounded-mgenplus/package.nix  |   8 +-
 pkgs/by-name/ru/runit/package.nix             |   8 +-
 pkgs/by-name/ru/ruwudu/package.nix            |  10 +-
 pkgs/by-name/sa/sahel-fonts/package.nix       |   6 +-
 pkgs/by-name/sa/samim-fonts/package.nix       |   6 +-
 pkgs/by-name/sa/sampradaya/package.nix        |   6 +-
 pkgs/by-name/sc/schema2ldif/package.nix       |   6 +-
 pkgs/by-name/sc/scientifica/package.nix       |   6 +-
 pkgs/by-name/sd/sddm-astronaut/package.nix    |   6 +-
 .../se/selenium-server-standalone/package.nix |  12 +-
 pkgs/by-name/se/selfoss/package.nix           |   6 +-
 pkgs/by-name/sh/shabnam-fonts/package.nix     |   6 +-
 pkgs/by-name/sh/shapelib/package.nix          |   8 +-
 pkgs/by-name/sh/shortwave/package.nix         |   8 +-
 pkgs/by-name/si/sil-abyssinica/package.nix    |  10 +-
 pkgs/by-name/si/sil-padauk/package.nix        |  10 +-
 pkgs/by-name/si/simh/package.nix              |   5 +-
 pkgs/by-name/si/simp1e-cursors/package.nix    |   8 +-
 pkgs/by-name/sl/slang/package.nix             |   8 +-
 pkgs/by-name/sm/smc-chilanka/package.nix      |   8 +-
 pkgs/by-name/sm/smc-manjari/package.nix       |   8 +-
 pkgs/by-name/sm/smiley-sans/package.nix       |   6 +-
 pkgs/by-name/sn/sn-pro/package.nix            |   6 +-
 pkgs/by-name/so/socat/package.nix             |   6 +-
 pkgs/by-name/so/sogo/package.nix              |   6 +-
 pkgs/by-name/so/sope/package.nix              |   6 +-
 pkgs/by-name/so/sound-juicer/package.nix      |   8 +-
 pkgs/by-name/so/source-code-pro/package.nix   |   6 +-
 .../by-name/so/source-han-code-jp/package.nix |   6 +-
 pkgs/by-name/so/source-sans-pro/package.nix   |   6 +-
 pkgs/by-name/so/source-sans/package.nix       |   6 +-
 pkgs/by-name/so/source-serif-pro/package.nix  |   6 +-
 pkgs/by-name/so/source-serif/package.nix      |   6 +-
 pkgs/by-name/so/sourceHighlight/package.nix   | 159 +++++++++---------
 pkgs/by-name/sp/spaceship-prompt/package.nix  |   8 +-
 pkgs/by-name/sp/spleen/package.nix            |   6 +-
 pkgs/by-name/sq/sqlite-jdbc/package.nix       |   8 +-
 pkgs/by-name/sq/squeekboard/package.nix       |   8 +-
 pkgs/by-name/sr/sratom/package.nix            |   8 +-
 pkgs/by-name/sr/srtp/package.nix              |   8 +-
 pkgs/by-name/ss/ssh-agents/package.nix        |   6 +-
 pkgs/by-name/st/statifier/package.nix         |   6 +-
 pkgs/by-name/st/stix-otf/package.nix          |   6 +-
 pkgs/by-name/st/stix-two/package.nix          |   8 +-
 pkgs/by-name/st/stockfish/package.nix         |  10 +-
 pkgs/by-name/st/streamripper/package.nix      |  10 +-
 pkgs/by-name/st/stylish/package.nix           |   6 +-
 pkgs/by-name/su/sudo-font/package.nix         |   8 +-
 .../sw/sway-launcher-desktop/package.nix      |  14 +-
 pkgs/by-name/sw/swayosd/package.nix           |   8 +-
 pkgs/by-name/sy/sysz/package.nix              |   8 +-
 pkgs/by-name/ta/takao/package.nix             |   6 +-
 pkgs/by-name/ta/talloc/package.nix            |   6 +-
 pkgs/by-name/tc/tcptraceroute/package.nix     |   6 +-
 pkgs/by-name/te/televido/package.nix          |   8 +-
 pkgs/by-name/te/terra-station/package.nix     |  20 +--
 pkgs/by-name/te/tessen/package.nix            |   6 +-
 pkgs/by-name/th/theano/package.nix            |  10 +-
 pkgs/by-name/th/theme-obsidian2/package.nix   |   6 +-
 pkgs/by-name/ti/tibetan-machine/package.nix   |   6 +-
 pkgs/by-name/ti/tint2/package.nix             |   8 +-
 pkgs/by-name/ti/tinyscheme/package.nix        |  12 +-
 pkgs/by-name/tm/tmpmail/package.nix           |   6 +-
 pkgs/by-name/to/top-git/package.nix           |   8 +-
 pkgs/by-name/to/totem-pl-parser/package.nix   |   8 +-
 pkgs/by-name/tr/traccar/package.nix           |   6 +-
 pkgs/by-name/tr/tracefilegen/package.nix      |   8 +-
 pkgs/by-name/tr/trayer/package.nix            |   6 +-
 pkgs/by-name/tt/tt2020/package.nix            |   6 +-
 pkgs/by-name/tt/ttf-indic/package.nix         |   6 +-
 .../by-name/tt/ttf_bitstream_vera/package.nix |   6 +-
 pkgs/by-name/ud/udev-gothic-nf/package.nix    |   6 +-
 pkgs/by-name/ud/udev-gothic/package.nix       |   6 +-
 .../package.nix                               |   6 +-
 pkgs/by-name/un/unfonts-core/package.nix      |   6 +-
 pkgs/by-name/un/unfs3/package.nix             |  10 +-
 .../un/unicode-character-database/package.nix |   6 +-
 pkgs/by-name/un/unifont_upper/package.nix     |   6 +-
 pkgs/by-name/un/unixODBC/package.nix          |   8 +-
 pkgs/by-name/un/unscd/package.nix             |  14 +-
 pkgs/by-name/un/unzip/package.nix             |   8 +-
 pkgs/by-name/us/usbredir/package.nix          |   6 +-
 pkgs/by-name/ut/utox/package.nix              |   8 +-
 pkgs/by-name/va/vanilla-dmz/package.nix       |   6 +-
 pkgs/by-name/va/vassal/package.nix            |   6 +-
 pkgs/by-name/va/vazir-code-font/package.nix   |   6 +-
 pkgs/by-name/va/vazir-fonts/package.nix       |   6 +-
 pkgs/by-name/vd/vdo/package.nix               |   8 +-
 pkgs/by-name/vd/vdrsymbols/package.nix        |   6 +-
 pkgs/by-name/vi/victor-mono/package.nix       |   6 +-
 pkgs/by-name/vk/vkdt/package.nix              |  10 +-
 pkgs/by-name/vo/vollkorn/package.nix          |  10 +-
 pkgs/by-name/vu/vulkan-tools/package.nix      |   8 +-
 pkgs/by-name/wa/warp/package.nix              |   8 +-
 pkgs/by-name/we/weather-icons/package.nix     |   6 +-
 pkgs/by-name/we/weka/package.nix              |   8 +-
 pkgs/by-name/wh/whisparr/package.nix          |  16 +-
 pkgs/by-name/wh/whitesur-kde/package.nix      |   6 +-
 pkgs/by-name/wi/wildmidi/package.nix          |   6 +-
 pkgs/by-name/wi/wireless-regdb/package.nix    |   6 +-
 pkgs/by-name/wo/work-sans/package.nix         |   6 +-
 pkgs/by-name/wo/worldpainter/package.nix      |  16 +-
 pkgs/by-name/wq/wqy_microhei/package.nix      |   6 +-
 pkgs/by-name/wq/wqy_zenhei/package.nix        |   6 +-
 pkgs/by-name/wr/wrk2/package.nix              |   6 +-
 pkgs/by-name/x4/x42-plugins/package.nix       |   6 +-
 pkgs/by-name/xe/xedit/package.nix             |   6 +-
 pkgs/by-name/xe/xeus-zmq/package.nix          |   6 +-
 pkgs/by-name/xf/xfce4-icon-theme/package.nix  |   8 +-
 pkgs/by-name/xf/xfwm4-themes/package.nix      |   8 +-
 pkgs/by-name/xk/xkbd/package.nix              |   6 +-
 pkgs/by-name/xl/xlockmore/package.nix         |   8 +-
 pkgs/by-name/xm/xmlrpc_c/package.nix          |   8 +-
 pkgs/by-name/xm/xmltoman/package.nix          |   6 +-
 pkgs/by-name/xm/xmp/package.nix               |   6 +-
 pkgs/by-name/ya/yas/package.nix               |   6 +-
 pkgs/by-name/yu/yunfaavatar/package.nix       |   6 +-
 pkgs/by-name/za/zammad/update.nix             |   6 +-
 pkgs/by-name/zc/zchaff/package.nix            |   6 +-
 pkgs/by-name/ze/zenoh-c/package.nix           |   8 +-
 pkgs/by-name/zi/zilla-slab/package.nix        |   6 +-
 pkgs/by-name/zi/zip/package.nix               |   8 +-
 pkgs/by-name/zo/zopfli/package.nix            |  10 +-
 pkgs/by-name/zs/zs-wait4host/package.nix      |   6 +-
 pkgs/by-name/zs/zsh-autocomplete/package.nix  |   6 +-
 pkgs/by-name/zs/zsh-autopair/package.nix      |   6 +-
 pkgs/by-name/zs/zsh-edit/package.nix          |   6 +-
 pkgs/by-name/zs/zsh-f-sy-h/package.nix        |   6 +-
 .../zsh-fast-syntax-highlighting/package.nix  |   6 +-
 .../zsh-history-search-multi-word/package.nix |   6 +-
 .../zs/zsh-system-clipboard/package.nix       |   8 +-
 pkgs/by-name/zs/zsh-wd/package.nix            |   8 +-
 pkgs/by-name/zs/zstxtns-utils/package.nix     |   6 +-
 570 files changed, 2247 insertions(+), 2219 deletions(-)

[nixlore: this patch is 610214 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/_0/_0xpropo/package.nix b/pkgs/by-name/_0/_0xpropo/package.nix
diff --git a/pkgs/by-name/_0/_0xproto/package.nix b/pkgs/by-name/_0/_0xproto/package.nix
diff --git a/pkgs/by-name/_3/_3270font/package.nix b/pkgs/by-name/_3/_3270font/package.nix
diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
diff --git a/pkgs/by-name/ab/abaddon/package.nix b/pkgs/by-name/ab/abaddon/package.nix
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
diff --git a/pkgs/by-name/ag/agdsn-zsh-config/package.nix b/pkgs/by-name/ag/agdsn-zsh-config/package.nix
diff --git a/pkgs/by-name/ag/agi/package.nix b/pkgs/by-name/ag/agi/package.nix
diff --git a/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix b/pkgs/by-name/ag/agkozak-zsh-prompt/package.nix
diff --git a/pkgs/by-name/al/alkalami/package.nix b/pkgs/by-name/al/alkalami/package.nix
diff --git a/pkgs/by-name/al/alpine-make-rootfs/package.nix b/pkgs/by-name/al/alpine-make-rootfs/package.nix
diff --git a/pkgs/by-name/al/altermime/package.nix b/pkgs/by-name/al/altermime/package.nix
diff --git a/pkgs/by-name/am/amiri/package.nix b/pkgs/by-name/am/amiri/package.nix
diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
diff --git a/pkgs/by-name/an/andika/package.nix b/pkgs/by-name/an/andika/package.nix
diff --git a/pkgs/by-name/an/ankacoder-condensed/package.nix b/pkgs/by-name/an/ankacoder-condensed/package.nix
diff --git a/pkgs/by-name/an/ankacoder/package.nix b/pkgs/by-name/an/ankacoder/package.nix
diff --git a/pkgs/by-name/an/annapurna-sil/package.nix b/pkgs/by-name/an/annapurna-sil/package.nix
diff --git a/pkgs/by-name/an/anonymousPro/package.nix b/pkgs/by-name/an/anonymousPro/package.nix
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
diff --git a/pkgs/by-name/ar/arachne-pnr/package.nix b/pkgs/by-name/ar/arachne-pnr/package.nix
diff --git a/pkgs/by-name/ar/arc-icon-theme/package.nix b/pkgs/by-name/ar/arc-icon-theme/package.nix
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
diff --git a/pkgs/by-name/ar/arkpandora_ttf/package.nix b/pkgs/by-name/ar/arkpandora_ttf/package.nix
diff --git a/pkgs/by-name/ar/arphic-ukai/package.nix b/pkgs/by-name/ar/arphic-ukai/package.nix
diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
diff --git a/pkgs/by-name/b6/b612/package.nix b/pkgs/by-name/b6/b612/package.nix
diff --git a/pkgs/by-name/ba/baekmuk-ttf/package.nix b/pkgs/by-name/ba/baekmuk-ttf/package.nix
diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
diff --git a/pkgs/by-name/bb/bbin/package.nix b/pkgs/by-name/bb/bbin/package.nix
diff --git a/pkgs/by-name/be/beedii/package.nix b/pkgs/by-name/be/beedii/package.nix
diff --git a/pkgs/by-name/be/behdad-fonts/package.nix b/pkgs/by-name/be/behdad-fonts/package.nix
diff --git a/pkgs/by-name/bf/bftpd/package.nix b/pkgs/by-name/bf/bftpd/package.nix
diff --git a/pkgs/by-name/bi/bibata-cursors-translucent/package.nix b/pkgs/by-name/bi/bibata-cursors-translucent/package.nix
diff --git a/pkgs/by-name/bi/bibata-cursors/package.nix b/pkgs/by-name/bi/bibata-cursors/package.nix
diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
diff --git a/pkgs/by-name/bl/bluemap/package.nix b/pkgs/by-name/bl/bluemap/package.nix
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
diff --git a/pkgs/by-name/bo/bootiso/package.nix b/pkgs/by-name/bo/bootiso/package.nix
diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
diff --git a/pkgs/by-name/bt/btrfs-snap/package.nix b/pkgs/by-name/bt/btrfs-snap/package.nix
diff --git a/pkgs/by-name/bu/bully/package.nix b/pkgs/by-name/bu/bully/package.nix
diff --git a/pkgs/by-name/c-/c-ares/package.nix b/pkgs/by-name/c-/c-ares/package.nix
diff --git a/pkgs/by-name/ca/cabin/package.nix b/pkgs/by-name/ca/cabin/package.nix
diff --git a/pkgs/by-name/ca/caladea/package.nix b/pkgs/by-name/ca/caladea/package.nix
diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
diff --git a/pkgs/by-name/ca/capitaine-cursors-themed/package.nix b/pkgs/by-name/ca/capitaine-cursors-themed/package.nix
diff --git a/pkgs/by-name/ca/capitaine-cursors/package.nix b/pkgs/by-name/ca/capitaine-cursors/package.nix
diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
diff --git a/pkgs/by-name/ca/carlito/package.nix b/pkgs/by-name/ca/carlito/package.nix
diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
diff --git a/pkgs/by-name/cb/cbftp/package.nix b/pkgs/by-name/cb/cbftp/package.nix
diff --git a/pkgs/by-name/cb/cbrowser/package.nix b/pkgs/by-name/cb/cbrowser/package.nix
diff --git a/pkgs/by-name/cc/cc65/package.nix b/pkgs/by-name/cc/cc65/package.nix
diff --git a/pkgs/by-name/cc/ccsymbols/package.nix b/pkgs/by-name/cc/ccsymbols/package.nix
diff --git a/pkgs/by-name/cc/cctag/package.nix b/pkgs/by-name/cc/cctag/package.nix
diff --git a/pkgs/by-name/cf/cfdg/package.nix b/pkgs/by-name/cf/cfdg/package.nix
diff --git a/pkgs/by-name/ch/charis-sil/package.nix b/pkgs/by-name/ch/charis-sil/package.nix
diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
diff --git a/pkgs/by-name/cl/cl/package.nix b/pkgs/by-name/cl/cl/package.nix
diff --git a/pkgs/by-name/cl/cldr-annotations/package.nix b/pkgs/by-name/cl/cldr-annotations/package.nix
diff --git a/pkgs/by-name/cl/cln/package.nix b/pkgs/by-name/cl/cln/package.nix
diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
diff --git a/pkgs/by-name/cl/clutter-gst/package.nix b/pkgs/by-name/cl/clutter-gst/package.nix
diff --git a/pkgs/by-name/cm/cm_unicode/package.nix b/pkgs/by-name/cm/cm_unicode/package.nix
diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
diff --git a/pkgs/by-name/cn/cnstrokeorder/package.nix b/pkgs/by-name/cn/cnstrokeorder/package.nix
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
diff --git a/pkgs/by-name/co/colorless/package.nix b/pkgs/by-name/co/colorless/package.nix
diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix
diff --git a/pkgs/by-name/co/comic-relief/package.nix b/pkgs/by-name/co/comic-relief/package.nix
diff --git a/pkgs/by-name/co/complete-alias/package.nix b/pkgs/by-name/co/complete-alias/package.nix
diff --git a/pkgs/by-name/co/contrast/package.nix b/pkgs/by-name/co/contrast/package.nix
diff --git a/pkgs/by-name/co/copyright-update/package.nix b/pkgs/by-name/co/copyright-update/package.nix
diff --git a/pkgs/by-name/co/courier-prime/package.nix b/pkgs/by-name/co/courier-prime/package.nix
diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
diff --git a/pkgs/by-name/cp/cpp-netlib/package.nix b/pkgs/by-name/cp/cpp-netlib/package.nix
diff --git a/pkgs/by-name/cp/cppreference-doc/package.nix b/pkgs/by-name/cp/cppreference-doc/package.nix
diff --git a/pkgs/by-name/cr/crimson/package.nix b/pkgs/by-name/cr/crimson/package.nix
diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
diff --git a/pkgs/by-name/cs/csmith/package.nix b/pkgs/by-name/cs/csmith/package.nix
diff --git a/pkgs/by-name/cu/culmus/package.nix b/pkgs/by-name/cu/culmus/package.nix
diff --git a/pkgs/by-name/cu/curie/package.nix b/pkgs/by-name/cu/curie/package.nix
diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
diff --git a/pkgs/by-name/d2/d2coding/package.nix b/pkgs/by-name/d2/d2coding/package.nix
diff --git a/pkgs/by-name/db/dblatex/package.nix b/pkgs/by-name/db/dblatex/package.nix
diff --git a/pkgs/by-name/db/dbqn/package.nix b/pkgs/by-name/db/dbqn/package.nix
diff --git a/pkgs/by-name/db/dbus_cplusplus/package.nix b/pkgs/by-name/db/dbus_cplusplus/package.nix
diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
diff --git a/pkgs/by-name/dd/ddrescueview/package.nix b/pkgs/by-name/dd/ddrescueview/package.nix
diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
diff --git a/pkgs/by-name/de/descent3-unwrapped/package.nix b/pkgs/by-name/de/descent3-unwrapped/package.nix
diff --git a/pkgs/by-name/dg/dgen-sdl/package.nix b/pkgs/by-name/dg/dgen-sdl/package.nix
diff --git a/pkgs/by-name/di/di/package.nix b/pkgs/by-name/di/di/package.nix
diff --git a/pkgs/by-name/di/diebahn/package.nix b/pkgs/by-name/di/diebahn/package.nix
diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
diff --git a/pkgs/by-name/di/discocss/package.nix b/pkgs/by-name/di/discocss/package.nix
diff --git a/pkgs/by-name/di/discord-sh/package.nix b/pkgs/by-name/di/discord-sh/package.nix
diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
diff --git a/pkgs/by-name/dm/dm-sans/package.nix b/pkgs/by-name/dm/dm-sans/package.nix
diff --git a/pkgs/by-name/do/doas-sudo-shim/package.nix b/pkgs/by-name/do/doas-sudo-shim/package.nix
diff --git a/pkgs/by-name/do/dosis/package.nix b/pkgs/by-name/do/dosis/package.nix
diff --git a/pkgs/by-name/do/doulos-sil/package.nix b/pkgs/by-name/do/doulos-sil/package.nix
diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
diff --git a/pkgs/by-name/ea/easytag/package.nix b/pkgs/by-name/ea/easytag/package.nix
diff --git a/pkgs/by-name/eb/ebook2cw/package.nix b/pkgs/by-name/eb/ebook2cw/package.nix
diff --git a/pkgs/by-name/ec/eccodes/package.nix b/pkgs/by-name/ec/eccodes/package.nix
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
diff --git a/pkgs/by-name/ed/edwin/package.nix b/pkgs/by-name/ed/edwin/package.nix
diff --git a/pkgs/by-name/em/emacs-all-the-icons-fonts/package.nix b/pkgs/by-name/em/emacs-all-the-icons-fonts/package.nix
diff --git a/pkgs/by-name/em/emblem/package.nix b/pkgs/by-name/em/emblem/package.nix
diff --git a/pkgs/by-name/em/emuflight-configurator/package.nix b/pkgs/by-name/em/emuflight-configurator/package.nix
diff --git a/pkgs/by-name/en/encode-sans/package.nix b/pkgs/by-name/en/encode-sans/package.nix
diff --git a/pkgs/by-name/er/er-patcher/package.nix b/pkgs/by-name/er/er-patcher/package.nix
diff --git a/pkgs/by-name/ew/eweb/package.nix b/pkgs/by-name/ew/eweb/package.nix
diff --git a/pkgs/by-name/ez/ezra-sil/package.nix b/pkgs/by-name/ez/ezra-sil/package.nix
diff --git a/pkgs/by-name/fa/faba-icon-theme/package.nix b/pkgs/by-name/fa/faba-icon-theme/package.nix
diff --git a/pkgs/by-name/fa/facedetect/package.nix b/pkgs/by-name/fa/facedetect/package.nix
diff --git a/pkgs/by-name/fa/fantasque-sans-mono/package.nix b/pkgs/by-name/fa/fantasque-sans-mono/package.nix
diff --git a/pkgs/by-name/fe/fet-sh/package.nix b/pkgs/by-name/fe/fet-sh/package.nix
diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix
diff --git a/pkgs/by-name/fi/fira-mono/package.nix b/pkgs/by-name/fi/fira-mono/package.nix
diff --git a/pkgs/by-name/fi/fira-sans/package.nix b/pkgs/by-name/fi/fira-sans/package.nix
diff --git a/pkgs/by-name/fi/firmware-manager/package.nix b/pkgs/by-name/fi/firmware-manager/package.nix
diff --git a/pkgs/by-name/fi/fixedsys-excelsior/package.nix b/pkgs/by-name/fi/fixedsys-excelsior/package.nix
diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
diff --git a/pkgs/by-name/fl/flatbuffers_23/package.nix b/pkgs/by-name/fl/flatbuffers_23/package.nix
diff --git a/pkgs/by-name/fl/flink/package.nix b/pkgs/by-name/fl/flink/package.nix
diff --git a/pkgs/by-name/fl/flix/package.nix b/pkgs/by-name/fl/flix/package.nix
diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
diff --git a/pkgs/by-name/fr/fragments/package.nix b/pkgs/by-name/fr/fragments/package.nix
diff --git a/pkgs/by-name/fr/fraunces/package.nix b/pkgs/by-name/fr/fraunces/package.nix
diff --git a/pkgs/by-name/fr/freedroid/package.nix b/pkgs/by-name/fr/freedroid/package.nix
diff --git a/pkgs/by-name/fr/freefont_ttf/package.nix b/pkgs/by-name/fr/freefont_ttf/package.nix
diff --git a/pkgs/by-name/fr/freeradius/package.nix b/pkgs/by-name/fr/freeradius/package.nix
diff --git a/pkgs/by-name/fs/fsatrace/package.nix b/pkgs/by-name/fs/fsatrace/package.nix
diff --git a/pkgs/by-name/fs/fsv/package.nix b/pkgs/by-name/fs/fsv/package.nix
diff --git a/pkgs/by-name/fu/fuseiso/package.nix b/pkgs/by-name/fu/fuseiso/package.nix
diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
diff --git a/pkgs/by-name/ga/galatia-sil/package.nix b/pkgs/by-name/ga/galatia-sil/package.nix
diff --git a/pkgs/by-name/ga/gandom-fonts/package.nix b/pkgs/by-name/ga/gandom-fonts/package.nix
diff --git a/pkgs/by-name/ga/garamond-libre/package.nix b/pkgs/by-name/ga/garamond-libre/package.nix
diff --git a/pkgs/by-name/ge/gentium-book-basic/package.nix b/pkgs/by-name/ge/gentium-book-basic/package.nix
diff --git a/pkgs/by-name/ge/getoptions/package.nix b/pkgs/by-name/ge/getoptions/package.nix
diff --git a/pkgs/by-name/ge/gexiv2/package.nix b/pkgs/by-name/ge/gexiv2/package.nix
diff --git a/pkgs/by-name/gh/gh-contribs/package.nix b/pkgs/by-name/gh/gh-contribs/package.nix
diff --git a/pkgs/by-name/gi/giph/package.nix b/pkgs/by-name/gi/giph/package.nix
diff --git a/pkgs/by-name/gi/git-annex-remote-rclone/package.nix b/pkgs/by-name/gi/git-annex-remote-rclone/package.nix
diff --git a/pkgs/by-name/gi/git-identity/package.nix b/pkgs/by-name/gi/git-identity/package.nix
diff --git a/pkgs/by-name/gl/glade/package.nix b/pkgs/by-name/gl/glade/package.nix
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
diff --git a/pkgs/by-name/gl/glide-media-player/package.nix b/pkgs/by-name/gl/glide-media-player/package.nix
diff --git a/pkgs/by-name/gl/glpk/package.nix b/pkgs/by-name/gl/glpk/package.nix
diff --git a/pkgs/by-name/gl/glucose/package.nix b/pkgs/by-name/gl/glucose/package.nix
diff --git a/pkgs/by-name/gn/gnome-menus/package.nix b/pkgs/by-name/gn/gnome-menus/package.nix
diff --git a/pkgs/by-name/gn/gnome-multi-writer/package.nix b/pkgs/by-name/gn/gnome-multi-writer/package.nix
diff --git a/pkgs/by-name/gn/gnome-photos/package.nix b/pkgs/by-name/gn/gnome-photos/package.nix
diff --git a/pkgs/by-name/gn/gnome-pomodoro/package.nix b/pkgs/by-name/gn/gnome-pomodoro/package.nix
diff --git a/pkgs/by-name/gn/gnome-themes-extra/package.nix b/pkgs/by-name/gn/gnome-themes-extra/package.nix
diff --git a/pkgs/by-name/gn/gnome-video-effects/package.nix b/pkgs/by-name/gn/gnome-video-effects/package.nix
diff --git a/pkgs/by-name/gn/gnote/package.nix b/pkgs/by-name/gn/gnote/package.nix
diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
diff --git a/pkgs/by-name/go/gob2/package.nix b/pkgs/by-name/go/gob2/package.nix
diff --git a/pkgs/by-name/go/goocanvasmm2/package.nix b/pkgs/by-name/go/goocanvasmm2/package.nix
diff --git a/pkgs/by-name/go/google-java-format/package.nix b/pkgs/by-name/go/google-java-format/package.nix
diff --git a/pkgs/by-name/gr/grilo-plugins/package.nix b/pkgs/by-name/gr/grilo-plugins/package.nix
diff --git a/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix b/pkgs/by-name/gs/gsettings-desktop-schemas/package.nix
diff --git a/pkgs/by-name/gs/gsound/package.nix b/pkgs/by-name/gs/gsound/package.nix
diff --git a/pkgs/by-name/gs/gspell/package.nix b/pkgs/by-name/gs/gspell/package.nix
diff --git a/pkgs/by-name/gt/gtkspellmm/package.nix b/pkgs/by-name/gt/gtkspellmm/package.nix
diff --git a/pkgs/by-name/gt/gtranslator/package.nix b/pkgs/by-name/gt/gtranslator/package.nix
diff --git a/pkgs/by-name/gu/gupnp-dlna/package.nix b/pkgs/by-name/gu/gupnp-dlna/package.nix
diff --git a/pkgs/by-name/gu/gusb/package.nix b/pkgs/by-name/gu/gusb/package.nix
diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
diff --git a/pkgs/by-name/ha/hack-font/package.nix b/pkgs/by-name/ha/hack-font/package.nix
diff --git a/pkgs/by-name/ha/hackneyed/package.nix b/pkgs/by-name/ha/hackneyed/package.nix
diff --git a/pkgs/by-name/ha/hanazono/package.nix b/pkgs/by-name/ha/hanazono/package.nix
diff --git a/pkgs/by-name/ha/hasklig/package.nix b/pkgs/by-name/ha/hasklig/package.nix
diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
diff --git a/pkgs/by-name/he/headset-charge-indicator/package.nix b/pkgs/by-name/he/headset-charge-indicator/package.nix
diff --git a/pkgs/by-name/he/health/package.nix b/pkgs/by-name/he/health/package.nix
diff --git a/pkgs/by-name/he/helvum/package.nix b/pkgs/by-name/he/helvum/package.nix
diff --git a/pkgs/by-name/he/hermit/package.nix b/pkgs/by-name/he/hermit/package.nix
diff --git a/pkgs/by-name/ht/htmlunit-driver/package.nix b/pkgs/by-name/ht/htmlunit-driver/package.nix
diff --git a/pkgs/by-name/ht/http2tcp/package.nix b/pkgs/by-name/ht/http2tcp/package.nix
diff --git a/pkgs/by-name/ht/https-dns-proxy/package.nix b/pkgs/by-name/ht/https-dns-proxy/package.nix
diff --git a/pkgs/by-name/hu/humanity-icon-theme/package.nix b/pkgs/by-name/hu/humanity-icon-theme/package.nix
diff --git a/pkgs/by-name/hy/hyperscrypt-font/package.nix b/pkgs/by-name/hy/hyperscrypt-font/package.nix
diff --git a/pkgs/by-name/i-/i-dot-ming/package.nix b/pkgs/by-name/i-/i-dot-ming/package.nix
diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
diff --git a/pkgs/by-name/ic/iconpack-jade/package.nix b/pkgs/by-name/ic/iconpack-jade/package.nix
diff --git a/pkgs/by-name/ic/iconpack-obsidian/package.nix b/pkgs/by-name/ic/iconpack-obsidian/package.nix
diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
diff --git a/pkgs/by-name/in/inconsolata-lgc/package.nix b/pkgs/by-name/in/inconsolata-lgc/package.nix
diff --git a/pkgs/by-name/in/incron/package.nix b/pkgs/by-name/in/incron/package.nix
diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
diff --git a/pkgs/by-name/in/inflow/package.nix b/pkgs/by-name/in/inflow/package.nix
diff --git a/pkgs/by-name/in/inriafonts/package.nix b/pkgs/by-name/in/inriafonts/package.nix
diff --git a/pkgs/by-name/in/intel2200BGFirmware/package.nix b/pkgs/by-name/in/intel2200BGFirmware/package.nix
diff --git a/pkgs/by-name/in/inter/package.nix b/pkgs/by-name/in/inter/package.nix
diff --git a/pkgs/by-name/in/intercal/package.nix b/pkgs/by-name/in/intercal/package.nix
diff --git a/pkgs/by-name/ip/iplan/package.nix b/pkgs/by-name/ip/iplan/package.nix
diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
diff --git a/pkgs/by-name/iw/iwona/package.nix b/pkgs/by-name/iw/iwona/package.nix
diff --git a/pkgs/by-name/ja/jama/package.nix b/pkgs/by-name/ja/jama/package.nix
diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
diff --git a/pkgs/by-name/jf/jflex/package.nix b/pkgs/by-name/jf/jflex/package.nix
diff --git a/pkgs/by-name/jh/jhead/package.nix b/pkgs/by-name/jh/jhead/package.nix
diff --git a/pkgs/by-name/ji/jigmo/package.nix b/pkgs/by-name/ji/jigmo/package.nix
diff --git a/pkgs/by-name/jo/jost/package.nix b/pkgs/by-name/jo/jost/package.nix
diff --git a/pkgs/by-name/jr/jreleaser-cli/package.nix b/pkgs/by-name/jr/jreleaser-cli/package.nix
diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
diff --git a/pkgs/by-name/js/jsonrpc-glib/package.nix b/pkgs/by-name/js/jsonrpc-glib/package.nix
diff --git a/pkgs/by-name/ju/julia-mono/package.nix b/pkgs/by-name/ju/julia-mono/package.nix
diff --git a/pkgs/by-name/ju/jumpapp/package.nix b/pkgs/by-name/ju/jumpapp/package.nix
diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
diff --git a/pkgs/by-name/ju/junicode/package.nix b/pkgs/by-name/ju/junicode/package.nix
diff --git a/pkgs/by-name/ju/jupp/package.nix b/pkgs/by-name/ju/jupp/package.nix
diff --git a/pkgs/by-name/ka/kacst/package.nix b/pkgs/by-name/ka/kacst/package.nix
diff --git a/pkgs/by-name/ka/karate/package.nix b/pkgs/by-name/ka/karate/package.nix
diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
diff --git a/pkgs/by-name/kh/khmeros/package.nix b/pkgs/by-name/kh/khmeros/package.nix
diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
diff --git a/pkgs/by-name/ko/kooha/package.nix b/pkgs/by-name/ko/kooha/package.nix
diff --git a/pkgs/by-name/ko/kora-icon-theme/package.nix b/pkgs/by-name/ko/kora-icon-theme/package.nix
diff --git a/pkgs/by-name/ko/koruri/package.nix b/pkgs/by-name/ko/koruri/package.nix
diff --git a/pkgs/by-name/ku/kubectl-node-shell/package.nix b/pkgs/by-name/ku/kubectl-node-shell/package.nix
diff --git a/pkgs/by-name/la/lao/package.nix b/pkgs/by-name/la/lao/package.nix
diff --git a/pkgs/by-name/la/last-resort/package.nix b/pkgs/by-name/la/last-resort/package.nix
diff --git a/pkgs/by-name/la/lavanda-gtk-theme/package.nix b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
diff --git a/pkgs/by-name/lc/lcms2/package.nix b/pkgs/by-name/lc/lcms2/package.nix
diff --git a/pkgs/by-name/lf/lftp/package.nix b/pkgs/by-name/lf/lftp/package.nix
diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
diff --git a/pkgs/by-name/li/libctb/package.nix b/pkgs/by-name/li/libctb/package.nix
diff --git a/pkgs/by-name/li/libdatrie/package.nix b/pkgs/by-name/li/libdatrie/package.nix
diff --git a/pkgs/by-name/li/libdazzle/package.nix b/pkgs/by-name/li/libdazzle/package.nix
diff --git a/pkgs/by-name/li/libdmapsharing/package.nix b/pkgs/by-name/li/libdmapsharing/package.nix
diff --git a/pkgs/by-name/li/liberastika/package.nix b/pkgs/by-name/li/liberastika/package.nix
diff --git a/pkgs/by-name/li/liberation-sans-narrow/package.nix b/pkgs/by-name/li/liberation-sans-narrow/package.nix
diff --git a/pkgs/by-name/li/libertinus/package.nix b/pkgs/by-name/li/libertinus/package.nix
diff --git a/pkgs/by-name/li/libfsm/package.nix b/pkgs/by-name/li/libfsm/package.nix
diff --git a/pkgs/by-name/li/libgdamm/package.nix b/pkgs/by-name/li/libgdamm/package.nix
diff --git a/pkgs/by-name/li/libgepub/package.nix b/pkgs/by-name/li/libgepub/package.nix
diff --git a/pkgs/by-name/li/libgig/package.nix b/pkgs/by-name/li/libgig/package.nix
diff --git a/pkgs/by-name/li/libgmpris/package.nix b/pkgs/by-name/li/libgmpris/package.nix
diff --git a/pkgs/by-name/li/libgnome-games-support_2_0/package.nix b/pkgs/by-name/li/libgnome-games-support_2_0/package.nix
diff --git a/pkgs/by-name/li/libgnomekbd/package.nix b/pkgs/by-name/li/libgnomekbd/package.nix
diff --git a/pkgs/by-name/li/libgovirt/package.nix b/pkgs/by-name/li/libgovirt/package.nix
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
diff --git a/pkgs/by-name/li/libgweather/package.nix b/pkgs/by-name/li/libgweather/package.nix
diff --git a/pkgs/by-name/li/libgxps/package.nix b/pkgs/by-name/li/libgxps/package.nix
diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
diff --git a/pkgs/by-name/li/libmaxminddb/package.nix b/pkgs/by-name/li/libmaxminddb/package.nix
diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
diff --git a/pkgs/by-name/li/libpointmatcher/package.nix b/pkgs/by-name/li/libpointmatcher/package.nix
diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
diff --git a/pkgs/by-name/li/libre-baskerville/package.nix b/pkgs/by-name/li/libre-baskerville/package.nix
diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
diff --git a/pkgs/by-name/li/libretro-core-info/package.nix b/pkgs/by-name/li/libretro-core-info/package.nix
diff --git a/pkgs/by-name/li/librseq/package.nix b/pkgs/by-name/li/librseq/package.nix
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
diff --git a/pkgs/by-name/li/libwbxml/package.nix b/pkgs/by-name/li/libwbxml/package.nix
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
diff --git a/pkgs/by-name/li/lightdm-tiny-greeter/package.nix b/pkgs/by-name/li/lightdm-tiny-greeter/package.nix
diff --git a/pkgs/by-name/li/lilex/package.nix b/pkgs/by-name/li/lilex/package.nix
diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
diff --git a/pkgs/by-name/li/listadmin/package.nix b/pkgs/by-name/li/listadmin/package.nix
diff --git a/pkgs/by-name/lk/lklug-sinhala/package.nix b/pkgs/by-name/lk/lklug-sinhala/package.nix
diff --git a/pkgs/by-name/lm/lmdb/package.nix b/pkgs/by-name/lm/lmdb/package.nix
diff --git a/pkgs/by-name/lm/lmmath/package.nix b/pkgs/by-name/lm/lmmath/package.nix
diff --git a/pkgs/by-name/lm/lmodern/package.nix b/pkgs/by-name/lm/lmodern/package.nix
diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
diff --git a/pkgs/by-name/lt/ltex-ls-plus/package.nix b/pkgs/by-name/lt/ltex-ls-plus/package.nix
diff --git a/pkgs/by-name/lt/ltex-ls/package.nix b/pkgs/by-name/lt/ltex-ls/package.nix
diff --git a/pkgs/by-name/lt/lttng-tools/package.nix b/pkgs/by-name/lt/lttng-tools/package.nix
diff --git a/pkgs/by-name/lu/luabridge/package.nix b/pkgs/by-name/lu/luabridge/package.nix
diff --git a/pkgs/by-name/lu/lucenepp/package.nix b/pkgs/by-name/lu/lucenepp/package.nix
diff --git a/pkgs/by-name/lv/lvmsync/package.nix b/pkgs/by-name/lv/lvmsync/package.nix
diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
diff --git a/pkgs/by-name/lx/lxgw-neoxihei/package.nix b/pkgs/by-name/lx/lxgw-neoxihei/package.nix
diff --git a/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix b/pkgs/by-name/lx/lxgw-wenkai-tc/package.nix
diff --git a/pkgs/by-name/lx/lxgw-wenkai/package.nix b/pkgs/by-name/lx/lxgw-wenkai/package.nix
diff --git a/pkgs/by-name/ma/marathi-cursive/package.nix b/pkgs/by-name/ma/marathi-cursive/package.nix
diff --git a/pkgs/by-name/ma/marst/package.nix b/pkgs/by-name/ma/marst/package.nix
diff --git a/pkgs/by-name/ma/martian-mono/package.nix b/pkgs/by-name/ma/martian-mono/package.nix
diff --git a/pkgs/by-name/ma/marwaita/package.nix b/pkgs/by-name/ma/marwaita/package.nix
diff --git a/pkgs/by-name/ma/material-design-icons/package.nix b/pkgs/by-name/ma/material-design-icons/package.nix
diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
diff --git a/pkgs/by-name/me/merriweather-sans/package.nix b/pkgs/by-name/me/merriweather-sans/package.nix
diff --git a/pkgs/by-name/me/merriweather/package.nix b/pkgs/by-name/me/merriweather/package.nix
diff --git a/pkgs/by-name/mi/minimodem/package.nix b/pkgs/by-name/mi/minimodem/package.nix
diff --git a/pkgs/by-name/mi/minissdpd/package.nix b/pkgs/by-name/mi/minissdpd/package.nix
diff --git a/pkgs/by-name/mi/mint-themes/package.nix b/pkgs/by-name/mi/mint-themes/package.nix
diff --git a/pkgs/by-name/mi/mint-x-icons/package.nix b/pkgs/by-name/mi/mint-x-icons/package.nix
diff --git a/pkgs/by-name/mi/mint-y-icons/package.nix b/pkgs/by-name/mi/mint-y-icons/package.nix
diff --git a/pkgs/by-name/mm/mm-common/package.nix b/pkgs/by-name/mm/mm-common/package.nix
diff --git a/pkgs/by-name/mn/mno16/package.nix b/pkgs/by-name/mn/mno16/package.nix
diff --git a/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix b/pkgs/by-name/mo/mobile-broadband-provider-info/package.nix
diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
diff --git a/pkgs/by-name/mo/mononoki/package.nix b/pkgs/by-name/mo/mononoki/package.nix
diff --git a/pkgs/by-name/mo/mousai/package.nix b/pkgs/by-name/mo/mousai/package.nix
diff --git a/pkgs/by-name/mo/mousetweaks/package.nix b/pkgs/by-name/mo/mousetweaks/package.nix
diff --git a/pkgs/by-name/mp/mp3gain/package.nix b/pkgs/by-name/mp/mp3gain/package.nix
diff --git a/pkgs/by-name/mp/mpfr/package.nix b/pkgs/by-name/mp/mpfr/package.nix
diff --git a/pkgs/by-name/mp/mpv-shim-default-shaders/package.nix b/pkgs/by-name/mp/mpv-shim-default-shaders/package.nix
diff --git a/pkgs/by-name/mp/mpv/scripts/vr-reversal.nix b/pkgs/by-name/mp/mpv/scripts/vr-reversal.nix
diff --git a/pkgs/by-name/ms/msitools/package.nix b/pkgs/by-name/ms/msitools/package.nix
diff --git a/pkgs/by-name/ms/mslink/package.nix b/pkgs/by-name/ms/mslink/package.nix
diff --git a/pkgs/by-name/ms/msr/package.nix b/pkgs/by-name/ms/msr/package.nix
diff --git a/pkgs/by-name/mu/muscle/package.nix b/pkgs/by-name/mu/muscle/package.nix
diff --git a/pkgs/by-name/mu/mutt-wizard/package.nix b/pkgs/by-name/mu/mutt-wizard/package.nix
diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
diff --git a/pkgs/by-name/na/nahid-fonts/package.nix b/pkgs/by-name/na/nahid-fonts/package.nix
diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
diff --git a/pkgs/by-name/na/nanorc/package.nix b/pkgs/by-name/na/nanorc/package.nix
diff --git a/pkgs/by-name/na/nanum-gothic-coding/package.nix b/pkgs/by-name/na/nanum-gothic-coding/package.nix
diff --git a/pkgs/by-name/na/nanum/package.nix b/pkgs/by-name/na/nanum/package.nix
diff --git a/pkgs/by-name/na/nasin-nanpa-helvetica/package.nix b/pkgs/by-name/na/nasin-nanpa-helvetica/package.nix
diff --git a/pkgs/by-name/na/nasin-nanpa-ucsur/package.nix b/pkgs/by-name/na/nasin-nanpa-ucsur/package.nix
diff --git a/pkgs/by-name/na/nasin-nanpa/package.nix b/pkgs/by-name/na/nasin-nanpa/package.nix
diff --git a/pkgs/by-name/na/national-park-typeface/package.nix b/pkgs/by-name/na/national-park-typeface/package.nix
diff --git a/pkgs/by-name/ne/neon/package.nix b/pkgs/by-name/ne/neon/package.nix
diff --git a/pkgs/by-name/ne/netselect/package.nix b/pkgs/by-name/ne/netselect/package.nix
diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
diff --git a/pkgs/by-name/ne/networkmanager-l2tp/package.nix b/pkgs/by-name/ne/networkmanager-l2tp/package.nix
diff --git a/pkgs/by-name/ne/networkmanager-openconnect/package.nix b/pkgs/by-name/ne/networkmanager-openconnect/package.nix
diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
diff --git a/pkgs/by-name/ne/networkmanager-vpnc/package.nix b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
diff --git a/pkgs/by-name/ne/networkmanagerapplet/package.nix b/pkgs/by-name/ne/networkmanagerapplet/package.nix
diff --git a/pkgs/by-name/ni/nika-fonts/package.nix b/pkgs/by-name/ni/nika-fonts/package.nix
diff --git a/pkgs/by-name/ni/nix-tour/package.nix b/pkgs/by-name/ni/nix-tour/package.nix
diff --git a/pkgs/by-name/no/nordzy-cursor-theme/package.nix b/pkgs/by-name/no/nordzy-cursor-theme/package.nix
diff --git a/pkgs/by-name/no/nordzy-icon-theme/package.nix b/pkgs/by-name/no/nordzy-icon-theme/package.nix
diff --git a/pkgs/by-name/no/norwester-font/package.nix b/pkgs/by-name/no/norwester-font/package.nix
diff --git a/pkgs/by-name/no/notify-client/package.nix b/pkgs/by-name/no/notify-client/package.nix
diff --git a/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix b/pkgs/by-name/no/noto-fonts-cjk-sans/package.nix
diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
diff --git a/pkgs/by-name/no/noto-fonts-color-emoji/package.nix b/pkgs/by-name/no/noto-fonts-color-emoji/package.nix
diff --git a/pkgs/by-name/no/noto-fonts-emoji-blob-bin/package.nix b/pkgs/by-name/no/noto-fonts-emoji-blob-bin/package.nix
diff --git a/pkgs/by-name/no/notonoto-35/package.nix b/pkgs/by-name/no/notonoto-35/package.nix
diff --git a/pkgs/by-name/no/notonoto-console/package.nix b/pkgs/by-name/no/notonoto-console/package.nix
diff --git a/pkgs/by-name/no/notonoto-hs-35/package.nix b/pkgs/by-name/no/notonoto-hs-35/package.nix
diff --git a/pkgs/by-name/no/notonoto-hs-console/package.nix b/pkgs/by-name/no/notonoto-hs-console/package.nix
diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
diff --git a/pkgs/by-name/nu/numix-cursor-theme/package.nix b/pkgs/by-name/nu/numix-cursor-theme/package.nix
diff --git a/pkgs/by-name/nu/numix-icon-theme-circle/package.nix b/pkgs/by-name/nu/numix-icon-theme-circle/package.nix
diff --git a/pkgs/by-name/nu/numix-icon-theme-square/package.nix b/pkgs/by-name/nu/numix-icon-theme-square/package.nix
diff --git a/pkgs/by-name/nu/nuweb/package.nix b/pkgs/by-name/nu/nuweb/package.nix
diff --git a/pkgs/by-name/of/office-code-pro/package.nix b/pkgs/by-name/of/office-code-pro/package.nix
diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
diff --git a/pkgs/by-name/oi/oil-buku/package.nix b/pkgs/by-name/oi/oil-buku/package.nix
diff --git a/pkgs/by-name/ol/oldsindhi/package.nix b/pkgs/by-name/ol/oldsindhi/package.nix
diff --git a/pkgs/by-name/ol/oldstandard/package.nix b/pkgs/by-name/ol/oldstandard/package.nix
diff --git a/pkgs/by-name/om/ombi/package.nix b/pkgs/by-name/om/ombi/package.nix
diff --git a/pkgs/by-name/op/open-fonts/package.nix b/pkgs/by-name/op/open-fonts/package.nix
diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
diff --git a/pkgs/by-name/op/opengrok/package.nix b/pkgs/by-name/op/opengrok/package.nix
diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
diff --git a/pkgs/by-name/or/oranchelo-icon-theme/package.nix b/pkgs/by-name/or/oranchelo-icon-theme/package.nix
diff --git a/pkgs/by-name/os/osquery/package.nix b/pkgs/by-name/os/osquery/package.nix
diff --git a/pkgs/by-name/ov/overpass/package.nix b/pkgs/by-name/ov/overpass/package.nix
diff --git a/pkgs/by-name/pa/paleta/package.nix b/pkgs/by-name/pa/paleta/package.nix
diff --git a/pkgs/by-name/pa/parastoo-fonts/package.nix b/pkgs/by-name/pa/parastoo-fonts/package.nix
diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
diff --git a/pkgs/by-name/pg/pg_checksums/package.nix b/pkgs/by-name/pg/pg_checksums/package.nix
diff --git a/pkgs/by-name/ph/phinger-cursors/package.nix b/pkgs/by-name/ph/phinger-cursors/package.nix
diff --git a/pkgs/by-name/ph/phodav/package.nix b/pkgs/by-name/ph/phodav/package.nix
diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
diff --git a/pkgs/by-name/pi/pika-backup/package.nix b/pkgs/by-name/pi/pika-backup/package.nix
diff --git a/pkgs/by-name/pi/pikopixel/package.nix b/pkgs/by-name/pi/pikopixel/package.nix
diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
diff --git a/pkgs/by-name/pk/pkcs11helper/package.nix b/pkgs/by-name/pk/pkcs11helper/package.nix
diff --git a/pkgs/by-name/pl/plm/package.nix b/pkgs/by-name/pl/plm/package.nix
diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
diff --git a/pkgs/by-name/po/podget/package.nix b/pkgs/by-name/po/podget/package.nix
diff --git a/pkgs/by-name/po/pokemonsay/package.nix b/pkgs/by-name/po/pokemonsay/package.nix
diff --git a/pkgs/by-name/po/pop-icon-theme/package.nix b/pkgs/by-name/po/pop-icon-theme/package.nix
diff --git a/pkgs/by-name/po/popcorntime/package.nix b/pkgs/by-name/po/popcorntime/package.nix
diff --git a/pkgs/by-name/po/poppins/package.nix b/pkgs/by-name/po/poppins/package.nix
diff --git a/pkgs/by-name/po/powershell-editor-services/package.nix b/pkgs/by-name/po/powershell-editor-services/package.nix
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
diff --git a/pkgs/by-name/pr/programmer-calculator/package.nix b/pkgs/by-name/pr/programmer-calculator/package.nix
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
diff --git a/pkgs/by-name/ps/ps3netsrv/package.nix b/pkgs/by-name/ps/ps3netsrv/package.nix
diff --git a/pkgs/by-name/ps/pslib/package.nix b/pkgs/by-name/ps/pslib/package.nix
diff --git a/pkgs/by-name/ps/psol/package.nix b/pkgs/by-name/ps/psol/package.nix
diff --git a/pkgs/by-name/ps/pspp/package.nix b/pkgs/by-name/ps/pspp/package.nix
diff --git a/pkgs/by-name/ps/psql2csv/package.nix b/pkgs/by-name/ps/psql2csv/package.nix
diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
diff --git a/pkgs/by-name/pu/public-sans/package.nix b/pkgs/by-name/pu/public-sans/package.nix
diff --git a/pkgs/by-name/pw/pws/package.nix b/pkgs/by-name/pw/pws/package.nix
diff --git a/pkgs/by-name/qu/quattrocento-sans/package.nix b/pkgs/by-name/qu/quattrocento-sans/package.nix
diff --git a/pkgs/by-name/qu/quattrocento/package.nix b/pkgs/by-name/qu/quattrocento/package.nix
diff --git a/pkgs/by-name/qu/quill-qr/package.nix b/pkgs/by-name/qu/quill-qr/package.nix
diff --git a/pkgs/by-name/ra/rapidxml/package.nix b/pkgs/by-name/ra/rapidxml/package.nix
diff --git a/pkgs/by-name/ra/rars/package.nix b/pkgs/by-name/ra/rars/package.nix
diff --git a/pkgs/by-name/re/read-it-later/package.nix b/pkgs/by-name/re/read-it-later/package.nix
diff --git a/pkgs/by-name/re/readarr/package.nix b/pkgs/by-name/re/readarr/package.nix
diff --git a/pkgs/by-name/re/reckon/package.nix b/pkgs/by-name/re/reckon/package.nix
diff --git a/pkgs/by-name/re/recursive/package.nix b/pkgs/by-name/re/recursive/package.nix
diff --git a/pkgs/by-name/re/redhat-official-fonts/package.nix b/pkgs/by-name/re/redhat-official-fonts/package.nix
diff --git a/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix b/pkgs/by-name/re/retroarch-joypad-autoconfig/package.nix
diff --git a/pkgs/by-name/re/retry/package.nix b/pkgs/by-name/re/retry/package.nix
diff --git a/pkgs/by-name/rh/rhodium-libre/package.nix b/pkgs/by-name/rh/rhodium-libre/package.nix
diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
diff --git a/pkgs/by-name/rm/rmtrash/package.nix b/pkgs/by-name/rm/rmtrash/package.nix
diff --git a/pkgs/by-name/rn/rnote/package.nix b/pkgs/by-name/rn/rnote/package.nix
diff --git a/pkgs/by-name/ro/roboto-flex/package.nix b/pkgs/by-name/ro/roboto-flex/package.nix
diff --git a/pkgs/by-name/ro/roboto-serif/package.nix b/pkgs/by-name/ro/roboto-serif/package.nix
diff --git a/pkgs/by-name/ro/romdirfs/package.nix b/pkgs/by-name/ro/romdirfs/package.nix
diff --git a/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
diff --git a/pkgs/by-name/ru/ruwudu/package.nix b/pkgs/by-name/ru/ruwudu/package.nix
diff --git a/pkgs/by-name/sa/sahel-fonts/package.nix b/pkgs/by-name/sa/sahel-fonts/package.nix
diff --git a/pkgs/by-name/sa/samim-fonts/package.nix b/pkgs/by-name/sa/samim-fonts/package.nix
diff --git a/pkgs/by-name/sa/sampradaya/package.nix b/pkgs/by-name/sa/sampradaya/package.nix
diff --git a/pkgs/by-name/sc/schema2ldif/package.nix b/pkgs/by-name/sc/schema2ldif/package.nix
diff --git a/pkgs/by-name/sc/scientifica/package.nix b/pkgs/by-name/sc/scientifica/package.nix
diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
diff --git a/pkgs/by-name/se/selenium-server-standalone/package.nix b/pkgs/by-name/se/selenium-server-standalone/package.nix
diff --git a/pkgs/by-name/se/selfoss/package.nix b/pkgs/by-name/se/selfoss/package.nix
diff --git a/pkgs/by-name/sh/shabnam-fonts/package.nix b/pkgs/by-name/sh/shabnam-fonts/package.nix
diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
diff --git a/pkgs/by-name/sh/shortwave/package.nix b/pkgs/by-name/sh/shortwave/package.nix
diff --git a/pkgs/by-name/si/sil-abyssinica/package.nix b/pkgs/by-name/si/sil-abyssinica/package.nix
diff --git a/pkgs/by-name/si/sil-padauk/package.nix b/pkgs/by-name/si/sil-padauk/package.nix
diff --git a/pkgs/by-name/si/simh/package.nix b/pkgs/by-name/si/simh/package.nix
diff --git a/pkgs/by-name/si/simp1e-cursors/package.nix b/pkgs/by-name/si/simp1e-cursors/package.nix
diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
diff --git a/pkgs/by-name/sm/smc-chilanka/package.nix b/pkgs/by-name/sm/smc-chilanka/package.nix
diff --git a/pkgs/by-name/sm/smc-manjari/package.nix b/pkgs/by-name/sm/smc-manjari/package.nix
diff --git a/pkgs/by-name/sm/smiley-sans/package.nix b/pkgs/by-name/sm/smiley-sans/package.nix
diff --git a/pkgs/by-name/sn/sn-pro/package.nix b/pkgs/by-name/sn/sn-pro/package.nix
diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
diff --git a/pkgs/by-name/so/sound-juicer/package.nix b/pkgs/by-name/so/sound-juicer/package.nix
diff --git a/pkgs/by-name/so/source-code-pro/package.nix b/pkgs/by-name/so/source-code-pro/package.nix
diff --git a/pkgs/by-name/so/source-han-code-jp/package.nix b/pkgs/by-name/so/source-han-code-jp/package.nix
diff --git a/pkgs/by-name/so/source-sans-pro/package.nix b/pkgs/by-name/so/source-sans-pro/package.nix
diff --git a/pkgs/by-name/so/source-sans/package.nix b/pkgs/by-name/so/source-sans/package.nix
diff --git a/pkgs/by-name/so/source-serif-pro/package.nix b/pkgs/by-name/so/source-serif-pro/package.nix
diff --git a/pkgs/by-name/so/source-serif/package.nix b/pkgs/by-name/so/source-serif/package.nix
diff --git a/pkgs/by-name/so/sourceHighlight/package.nix b/pkgs/by-name/so/sourceHighlight/package.nix
diff --git a/pkgs/by-name/sp/spaceship-prompt/package.nix b/pkgs/by-name/sp/spaceship-prompt/package.nix
diff --git a/pkgs/by-name/sp/spleen/package.nix b/pkgs/by-name/sp/spleen/package.nix
diff --git a/pkgs/by-name/sq/sqlite-jdbc/package.nix b/pkgs/by-name/sq/sqlite-jdbc/package.nix
diff --git a/pkgs/by-name/sq/squeekboard/package.nix b/pkgs/by-name/sq/squeekboard/package.nix
diff --git a/pkgs/by-name/sr/sratom/package.nix b/pkgs/by-name/sr/sratom/package.nix
diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
diff --git a/pkgs/by-name/ss/ssh-agents/package.nix b/pkgs/by-name/ss/ssh-agents/package.nix
diff --git a/pkgs/by-name/st/statifier/package.nix b/pkgs/by-name/st/statifier/package.nix
diff --git a/pkgs/by-name/st/stix-otf/package.nix b/pkgs/by-name/st/stix-otf/package.nix
diff --git a/pkgs/by-name/st/stix-two/package.nix b/pkgs/by-name/st/stix-two/package.nix
diff --git a/pkgs/by-name/st/stockfish/package.nix b/pkgs/by-name/st/stockfish/package.nix
diff --git a/pkgs/by-name/st/streamripper/package.nix b/pkgs/by-name/st/streamripper/package.nix
diff --git a/pkgs/by-name/st/stylish/package.nix b/pkgs/by-name/st/stylish/package.nix
diff --git a/pkgs/by-name/su/sudo-font/package.nix b/pkgs/by-name/su/sudo-font/package.nix
diff --git a/pkgs/by-name/sw/sway-launcher-desktop/package.nix b/pkgs/by-name/sw/sway-launcher-desktop/package.nix
diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
diff --git a/pkgs/by-name/sy/sysz/package.nix b/pkgs/by-name/sy/sysz/package.nix
diff --git a/pkgs/by-name/ta/takao/package.nix b/pkgs/by-name/ta/takao/package.nix
diff --git a/pkgs/by-name/ta/talloc/package.nix b/pkgs/by-name/ta/talloc/package.nix
diff --git a/pkgs/by-name/tc/tcptraceroute/package.nix b/pkgs/by-name/tc/tcptraceroute/package.nix
diff --git a/pkgs/by-name/te/televido/package.nix b/pkgs/by-name/te/televido/package.nix
diff --git a/pkgs/by-name/te/terra-station/package.nix b/pkgs/by-name/te/terra-station/package.nix
diff --git a/pkgs/by-name/te/tessen/package.nix b/pkgs/by-name/te/tessen/package.nix
diff --git a/pkgs/by-name/th/theano/package.nix b/pkgs/by-name/th/theano/package.nix
diff --git a/pkgs/by-name/th/theme-obsidian2/package.nix b/pkgs/by-name/th/theme-obsidian2/package.nix
diff --git a/pkgs/by-name/ti/tibetan-machine/package.nix b/pkgs/by-name/ti/tibetan-machine/package.nix
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
diff --git a/pkgs/by-name/ti/tinyscheme/package.nix b/pkgs/by-name/ti/tinyscheme/package.nix
diff --git a/pkgs/by-name/tm/tmpmail/package.nix b/pkgs/by-name/tm/tmpmail/package.nix
diff --git a/pkgs/by-name/to/top-git/package.nix b/pkgs/by-name/to/top-git/package.nix
diff --git a/pkgs/by-name/to/totem-pl-parser/package.nix b/pkgs/by-name/to/totem-pl-parser/package.nix
diff --git a/pkgs/by-name/tr/traccar/package.nix b/pkgs/by-name/tr/traccar/package.nix
diff --git a/pkgs/by-name/tr/tracefilegen/package.nix b/pkgs/by-name/tr/tracefilegen/package.nix
diff --git a/pkgs/by-name/tr/trayer/package.nix b/pkgs/by-name/tr/trayer/package.nix
diff --git a/pkgs/by-name/tt/tt2020/package.nix b/pkgs/by-name/tt/tt2020/package.nix
diff --git a/pkgs/by-name/tt/ttf-indic/package.nix b/pkgs/by-name/tt/ttf-indic/package.nix
diff --git a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
diff --git a/pkgs/by-name/ud/udev-gothic-nf/package.nix b/pkgs/by-name/ud/udev-gothic-nf/package.nix
diff --git a/pkgs/by-name/ud/udev-gothic/package.nix b/pkgs/by-name/ud/udev-gothic/package.nix
diff --git a/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix b/pkgs/by-name/ul/ultimate-oldschool-pc-font-pack/package.nix
diff --git a/pkgs/by-name/un/unfonts-core/package.nix b/pkgs/by-name/un/unfonts-core/package.nix
diff --git a/pkgs/by-name/un/unfs3/package.nix b/pkgs/by-name/un/unfs3/package.nix
diff --git a/pkgs/by-name/un/unicode-character-database/package.nix b/pkgs/by-name/un/unicode-character-database/package.nix
diff --git a/pkgs/by-name/un/unifont_upper/package.nix b/pkgs/by-name/un/unifont_upper/package.nix
diff --git a/pkgs/by-name/un/unixODBC/package.nix b/pkgs/by-name/un/unixODBC/package.nix
diff --git a/pkgs/by-name/un/unscd/package.nix b/pkgs/by-name/un/unscd/package.nix
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
diff --git a/pkgs/by-name/us/usbredir/package.nix b/pkgs/by-name/us/usbredir/package.nix
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
diff --git a/pkgs/by-name/va/vanilla-dmz/package.nix b/pkgs/by-name/va/vanilla-dmz/package.nix
diff --git a/pkgs/by-name/va/vassal/package.nix b/pkgs/by-name/va/vassal/package.nix
diff --git a/pkgs/by-name/va/vazir-code-font/package.nix b/pkgs/by-name/va/vazir-code-font/package.nix
diff --git a/pkgs/by-name/va/vazir-fonts/package.nix b/pkgs/by-name/va/vazir-fonts/package.nix
diff --git a/pkgs/by-name/vd/vdo/package.nix b/pkgs/by-name/vd/vdo/package.nix
diff --git a/pkgs/by-name/vd/vdrsymbols/package.nix b/pkgs/by-name/vd/vdrsymbols/package.nix
diff --git a/pkgs/by-name/vi/victor-mono/package.nix b/pkgs/by-name/vi/victor-mono/package.nix
diff --git a/pkgs/by-name/vk/vkdt/package.nix b/pkgs/by-name/vk/vkdt/package.nix
diff --git a/pkgs/by-name/vo/vollkorn/package.nix b/pkgs/by-name/vo/vollkorn/package.nix
diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
diff --git a/pkgs/by-name/we/weather-icons/package.nix b/pkgs/by-name/we/weather-icons/package.nix
diff --git a/pkgs/by-name/we/weka/package.nix b/pkgs/by-name/we/weka/package.nix
diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
diff --git a/pkgs/by-name/wh/whitesur-kde/package.nix b/pkgs/by-name/wh/whitesur-kde/package.nix
diff --git a/pkgs/by-name/wi/wildmidi/package.nix b/pkgs/by-name/wi/wildmidi/package.nix
diff --git a/pkgs/by-name/wi/wireless-regdb/package.nix b/pkgs/by-name/wi/wireless-regdb/package.nix
diff --git a/pkgs/by-name/wo/work-sans/package.nix b/pkgs/by-name/wo/work-sans/package.nix
diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
diff --git a/pkgs/by-name/wq/wqy_microhei/package.nix b/pkgs/by-name/wq/wqy_microhei/package.nix
diff --git a/pkgs/by-name/wq/wqy_zenhei/package.nix b/pkgs/by-name/wq/wqy_zenhei/package.nix
diff --git a/pkgs/by-name/wr/wrk2/package.nix b/pkgs/by-name/wr/wrk2/package.nix
diff --git a/pkgs/by-name/x4/x42-plugins/package.nix b/pkgs/by-name/x4/x42-plugins/package.nix
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
diff --git a/pkgs/by-name/xf/xfce4-icon-theme/package.nix b/pkgs/by-name/xf/xfce4-icon-theme/package.nix
diff --git a/pkgs/by-name/xf/xfwm4-themes/package.nix b/pkgs/by-name/xf/xfwm4-themes/package.nix
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
diff --git a/pkgs/by-name/xm/xmlrpc_c/package.nix b/pkgs/by-name/xm/xmlrpc_c/package.nix
diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
diff --git a/pkgs/by-name/xm/xmp/package.nix b/pkgs/by-name/xm/xmp/package.nix
diff --git a/pkgs/by-name/ya/yas/package.nix b/pkgs/by-name/ya/yas/package.nix
diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
diff --git a/pkgs/by-name/zc/zchaff/package.nix b/pkgs/by-name/zc/zchaff/package.nix
diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
diff --git a/pkgs/by-name/zi/zilla-slab/package.nix b/pkgs/by-name/zi/zilla-slab/package.nix
diff --git a/pkgs/by-name/zi/zip/package.nix b/pkgs/by-name/zi/zip/package.nix
diff --git a/pkgs/by-name/zo/zopfli/package.nix b/pkgs/by-name/zo/zopfli/package.nix
diff --git a/pkgs/by-name/zs/zs-wait4host/package.nix b/pkgs/by-name/zs/zs-wait4host/package.nix
diff --git a/pkgs/by-name/zs/zsh-autocomplete/package.nix b/pkgs/by-name/zs/zsh-autocomplete/package.nix
diff --git a/pkgs/by-name/zs/zsh-autopair/package.nix b/pkgs/by-name/zs/zsh-autopair/package.nix
diff --git a/pkgs/by-name/zs/zsh-edit/package.nix b/pkgs/by-name/zs/zsh-edit/package.nix
diff --git a/pkgs/by-name/zs/zsh-f-sy-h/package.nix b/pkgs/by-name/zs/zsh-f-sy-h/package.nix
diff --git a/pkgs/by-name/zs/zsh-fast-syntax-highlighting/package.nix b/pkgs/by-name/zs/zsh-fast-syntax-highlighting/package.nix
diff --git a/pkgs/by-name/zs/zsh-history-search-multi-word/package.nix b/pkgs/by-name/zs/zsh-history-search-multi-word/package.nix
diff --git a/pkgs/by-name/zs/zsh-system-clipboard/package.nix b/pkgs/by-name/zs/zsh-system-clipboard/package.nix
diff --git a/pkgs/by-name/zs/zsh-wd/package.nix b/pkgs/by-name/zs/zsh-wd/package.nix
diff --git a/pkgs/by-name/zs/zstxtns-utils/package.nix b/pkgs/by-name/zs/zstxtns-utils/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0c69f5b617126c45f486d1cca8ddd91a59479cfb.patch

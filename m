From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl, curlFull, curlWithGnuTls: move to pkgs/by-name; curlFull: include c-ares support
Date: Mon, 10 Aug 2026 19:49:00 +0000
Message-ID: <550289.c5245183993@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289#issuecomment-5245183993
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for chiming in on this @doronbehar.

There are two `*Full` packages in `pkgs/by-name` overriding a non-full package
```
git ls-files pkgs/by-name/ master | grep -- 'Full.*\.nix$' | nl
     1  pkgs/by-name/cu/curl-impersonateFull/package.nix
     2  pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
```
and nine `*-full` packages (two of which use `symLinkJoin`)
```
git ls-files pkgs/by-name/ master | grep -- '-full.*\.nix$' | nl
     1  pkgs/by-name/co/copyparty-full-buggy/package.nix
     2  pkgs/by-name/in/indi-full-nonfree/package.nix
     3  pkgs/by-name/in/indi-full/package.nix
     4  pkgs/by-name/li/libbluray-full/package.nix
     5  pkgs/by-name/li/lima-full/package.nix
     6  pkgs/by-name/lm/lmms-full/package.nix
     7  pkgs/by-name/os/ostree-full/package.nix
     8  pkgs/by-name/pa/parallel-full/package.nix
     9  pkgs/by-name/ti/tidal-cycles-full/package.nix
```
There are 6 `*With` packages in `pkgs/by-name` (one being a `makeSetupHook`)
```
git ls-files pkgs/by-name/ master | grep -- 'With.*\.nix$' | nl
     1  pkgs/by-name/li/libsshWithGssapi/package.nix
     2  pkgs/by-name/li/limesuiteWithGui/package.nix
     3  pkgs/by-name/pr/proverifWithGui/package.nix
     4  pkgs/by-name/sa/sageWithDoc/package.nix
     5  pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
     6  pkgs/by-name/xp/xpraWithNvenc/package.nix
```
and 24 `*-with` packages in `pkgs/by-name` of which only `soapysdr` uses `override`
```
git ls-files pkgs/by-name/ master | grep -- '-with.*\.nix$' | nl
     1  pkgs/by-name/al/alsa-lib-with-plugins/package.nix
     2  pkgs/by-name/as/asciidoctor-with-extensions/gemset.nix
     3  pkgs/by-name/as/asciidoctor-with-extensions/package.nix
     4  pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
     5  pkgs/by-name/ca/caja-with-extensions/package.nix
     6  pkgs/by-name/de/deadbeef-with-plugins/package.nix
     7  pkgs/by-name/ge/geany-with-vte/package.nix
     8  pkgs/by-name/ib/ibus-with-plugins/package.nix
     9  pkgs/by-name/in/indi-with-drivers/package.nix
    10  pkgs/by-name/li/libguestfs-with-appliance/package.nix
    11  pkgs/by-name/li/libpsl-with-scripts/package.nix
    12  pkgs/by-name/li/lilypond-with-fonts/package.nix
    13  pkgs/by-name/ma/mate-panel-with-applets/package.nix
    14  pkgs/by-name/na/nano/test-with-expect.nix
    15  pkgs/by-name/na/nanopb/test-message-with-annotations/default.nix
    16  pkgs/by-name/na/nanopb/test-message-with-options/default.nix
    17  pkgs/by-name/ne/nemo-with-extensions/package.nix
    18  pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix
    19  pkgs/by-name/pl/play-with-mpv/package.nix
    20  pkgs/by-name/ri/rictydiminished-with-firacode/package.nix
    21  pkgs/by-name/sa/sage/sage-with-env.nix
    22  pkgs/by-name/so/soapysdr-with-plugins/package.nix
    23  pkgs/by-name/te/textlint-rule-abbr-within-parentheses/package.nix
    24  pkgs/by-name/tu/tuxclocker-plugins-with-unfree/package.nix
```
I'm alright to keep `Full` and `With` for curl if folks feel that's the appropriate path forward, although I personally prefer `-full` and `-with`. And at least for `-full` there seems to be a slight majority in tree currently.

From: "SebastianWendel" <SebastianWendel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cangaroo: init at 0.10.0
Date: Mon, 13 Apr 2026 14:58:17 +0000
Message-ID: <504791.c4237371321@nixpkgs.nixlore.dev>
In-Reply-To: <504791@nixpkgs.nixlore.dev>
References: <504791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504791#issuecomment-4237371321
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ SuperSandro2000 I've restored the error state and can reproduce it locally.

```sh
nix build -L -v .#legacyPackages.x86_64-linux.cangaroo
this derivation will be built:
  /nix/store/mlkm3sazvf6r141f2hbl6fr65r47lxbg-cangaroo-0.10.0.drv
building '/nix/store/mlkm3sazvf6r141f2hbl6fr65r47lxbg-cangaroo-0.10.0.drv'...
cangaroo> structuredAttrs is enabled
cangaroo> Running phase: qmakePrePhase
cangaroo> Running phase: qtPreHook
cangaroo> Running phase: unpackPhase
cangaroo> unpacking source archive /nix/store/0jyi0pdaimk0daxm0inpszl7id1x9j1z-source
cangaroo> source root is source
cangaroo> Running phase: patchPhase
cangaroo> Running phase: updateAutotoolsGnuConfigScriptsPhase
cangaroo> Running phase: configurePhase
cangaroo> QMAKEPATH=/nix/store/z80qzbx69bws3ilwalnv43016z7vmgya-qtbase-6.10.2-dev:/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2
cangaroo> qmake PREFIX=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_OUT=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_DEV=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_BIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_QML=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/plugins
cangaroo> Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
cangaroo> Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
cangaroo> If this causes problems, reconfigure your locale. See the locale(1) manual
cangaroo> for more information.
cangaroo> Info: creating stash file /build/source/.qmake.stash
cangaroo> qmake: enabled parallel building
cangaroo> qmake: enabled parallel installing
cangaroo> Running phase: buildPhase
cangaroo> build flags: -j12 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
cangaroo> cd src/ && ( test -e Makefile || /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmake -o Makefile /build/source/src/src.pro PREFIX=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_OUT=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_DEV=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_BIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_QML=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/plugins ) && make -f Makefile
cangaroo> Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
cangaroo> Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
cangaroo> If this causes problems, reconfigure your locale. See the locale(1) manual
cangaroo> for more information.
cangaroo> Project ERROR: Unknown module(s) in QT: charts serialport
cangaroo> make: *** [Makefile:47: sub-src-make_first-ordered] Error 3
error: Cannot build '/nix/store/mlkm3sazvf6r141f2hbl6fr65r47lxbg-cangaroo-0.10.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0
       Last 25 log lines:
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0jyi0pdaimk0daxm0inpszl7id1x9j1z-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > QMAKEPATH=/nix/store/z80qzbx69bws3ilwalnv43016z7vmgya-qtbase-6.10.2-dev:/nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2
       > qmake PREFIX=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_OUT=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_DEV=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_BIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_QML=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/plugins
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Info: creating stash file /build/source/.qmake.stash
       > qmake: enabled parallel building
       > qmake: enabled parallel installing
       > Running phase: buildPhase
       > build flags: -j12 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash
       > cd src/ && ( test -e Makefile || /nix/store/9lf2mfhsk7s379mfsh8nqc4xabdg6dw6-qtbase-6.10.2/bin/qmake -o Makefile /build/source/src/src.pro PREFIX=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_OUT=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_DEV=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_BIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0 NIX_OUTPUT_QML=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/w1sgwpvv4fi0rmb3rwg0mcw8yq28pgx5-cangaroo-0.10.0/lib/qt-6/plugins ) && make -f Makefile
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Project ERROR: Unknown module(s) in QT: charts serialport
       > make: *** [Makefile:47: sub-src-make_first-ordered] Error 3
       For full logs, run:
         nix log /nix/store/mlkm3sazvf6r141f2hbl6fr65r47lxbg-cangaroo-0.10.0.drv
```

But the pipeline still marks the checks as passed – any idea why the error doesn't trigger there?

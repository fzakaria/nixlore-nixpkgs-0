From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cangaroo: init at 0.10.0
Date: Sun, 22 Nov 2026 21:38:32 +0000
Message-ID: <504791.c7086204436@nixpkgs.nixlore.dev>
In-Reply-To: <504791@nixpkgs.nixlore.dev>
References: <504791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504791#issuecomment-7086204436
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sebastianWendel putting the QT deps in `nativeBuildInputs` seems to work. I know this is not the way this is intended to be used, and I fear this breaks cross compilation.

  Full file
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  nix-update-script,
  pkg-config,
  libnl,
  python3,
  qt6,
}:

let
  python = python3.withPackages (ps: with ps; [ pybind11 ]);
in

stdenv.mkDerivation (finalAttrs: {
  pname = "cangaroo";
  version = "0.19.0";

  src = fetchFromGitHub {
    owner = "OpenAutoDiagLabs";
    repo = "CANgaroo";
    tag = "v${finalAttrs.version}";
    hash = "sha256-cTanV5PTr5aWEQT/YetGwaB6IjLpnwaLgLoxmQU71Qs=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  postPatch = ''
    patchShebangs .
  '';

  nativeBuildInputs = [
    pkg-config
    python
    qt6.qmake
    qt6.qtbase
    qt6.wrapQtAppsHook

    # Why does the build fail without these?
    qt6.qtcharts
    qt6.qtserialport
  ];

  buildInputs = [
    libnl
    python
    qt6.qtcharts
    qt6.qtserialport
  ];

  installPhase = ''
    runHook preInstall
    install bin/cangaroo -Dt $out/bin
    substituteInPlace cangaroo.desktop \
      --replace-fail 'Exec=/usr/bin/cangaroo' "Exec=$out/bin/cangaroo"
    install -D --target-directory="$out/share/applications" 'cangaroo.desktop'
    install -D --target-directory="$out/share/icons/hicolor/scalable/apps" 'src/assets/cangaroo.svg'
    runHook postInstall
  '';

  passthru = {
    inherit python;
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Open-source CAN bus analyzer";
    homepage = "https://github.com/OpenAutoDiagLabs/CANgaroo";
    changelog = "https://github.com/OpenAutoDiagLabs/CANgaroo/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl2Only;
    mainProgram = "cangaroo";
    maintainers = with lib.maintainers; [
      swendel
      wucke13
    ];
    platforms = lib.platforms.linux;
  };
})
```
Edit: I refined the build a little. Removing `qt6.*` from `buildInputs` breaks the build (so I assume the right one is actually linked used), I guess there is just a check in QMake to ensure they are there which is broken by `strictDeps`.

I'd be happy to see this package merged, it is a substantial upgrade from SavvyCAN. I'd be happy to become co-maintainer.

I'm trying cross-compiling, to be sure, this takes a while though:
```nix
# in nix repl
p = import <nixpkgs> { crossSystem = "aarch64-linux"; }
:b p.callPackage ./pkgs/cangaroo.nix {}
 ```
 Edit 2:

 ...and it does not cross compile:

 ```console
  > structuredAttrs is enabled
 > Error: detected mismatched Qt dependencies:
 >     /nix/store/mg8kkcsjc782n8pckwr71ibp9xvkvgxv-qtbase-aarch64-unknown-linux-gnu-6.11.2
 >     /nix/store/13zcfv30bdh4z5zm11wyb0jn0apb76cf-qtbase-6.11.2
 For full logs, run:
     nix log /nix/store/lv4a8q9flfchn5ykav9kl2dcba4bq2mq-cangaroo-aarch64-unknown-linux-gnu-0.19.0.drv
```
Hmpf.

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] qt6Packages: Cross fixes
Date: Fri, 30 Oct 2026 20:11:40 +0000
Message-ID: <581017.c6532508199@nixpkgs.nixlore.dev>
In-Reply-To: <581017@nixpkgs.nixlore.dev>
References: <581017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581017#issuecomment-6532508199
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I think the qt6 changes of https://github.com/NixOS/nixpkgs/pull/528088 can be merged safely, the packages here cross-compile fine with the old version of your PR

qt6Packages.qtwebengine needs bigger changes but pyqt6 can be built without it by disabling withPdf, although it fails with
```
Error: detected mismatched Qt dependencies:
    /nix/store/hrnc5szd8khv0r38c9bxwz16z69g24k3-qtbase-aarch64-unknown-linux-gnu-6.11.0
    /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0
```
with and without your PR



Without your PR when I apply the same kind of fix like pyqt5 has
```
  nativeBuildInputs =
    with qt6Packages;
    [
      pkg-config
      lndir
    ]
    ++ (
      with pkgsBuildTarget.targetPackages.qt6Packages;
      [
        qtbase
        qtsvg
        qtdeclarative
        qtwebchannel
        qtquick3d
        qtquicktimeline
      ]
      ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ qmake ]
      # ++ lib.optional withConnectivity qtconnectivity
      ++ lib.optional withMultimedia qtmultimedia
      ++ lib.optional withWebSockets qtwebsockets
      ++ lib.optional withLocation qtlocation
      ++ lib.optional withSerialPort qtserialport
      ++ lib.optional withSpeech qtspeech
      ++ lib.optional withPdf qtwebengine
    );
```
The build gets past the mismatched qt dependencies but still fails
```
Maybe you forgot to setup the environment?
Checking to see if the QtNfc bindings can be built...
/nix/store/hrnc5szd8khv0r38c9bxwz16z69g24k3-qtbase-aarch64-unknown-linux-gnu-6.11.0/bin/qmake QtNfc.pro
Project ERROR: Cannot run target compiler 'g++'. Output:
```

From: "sparky3387" <sparky3387@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayqt (indirect qtgreet)
Date: Mon, 05 Jan 2026 11:21:46 +0000
Message-ID: <455827.c3710023014@nixpkgs.nixlore.dev>
In-Reply-To: <455827@nixpkgs.nixlore.dev>
References: <455827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455827#issuecomment-3710023014
X-GitHub-Login: sparky3387
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee You get that error as handleExpose was added two months ago, you need to use wayqt 0.3.0 unstable to be able to use wayqt against qtWay 6.10

@arthsmn Could you please update the package with the following


```
{
  lib,
  stdenv,
  fetchFromGitLab,
  meson,
  ninja,
  pkg-config,
  kdePackages,
  qt6,
  dfl-ipc,
  dfl-utils,
  dfl-applications,
  dfl-login1,
  mpvSupport ? true,
  mpv,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "qtgreet";
  version = "2.0.4";

  src = fetchFromGitLab {
    owner = "marcusbritanicus";
    repo = "QtGreet";
    rev = "v${finalAttrs.version}";
    hash = "sha256-5csKvBiffW+yHuNyFqxOE5bcsTWlyoLwFxuPH0WlFAE=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    (kdePackages.wayqt.overrideAttrs (oldAttrs: {
      pname = "wayqt-fixed";
      version = "0.3.0-unstable-2026-01-05";
      src = fetchFromGitLab {
        owner = "desktop-frameworks";
        repo = "wayqt";
        rev = "2750cd93a3110bff6345f9e2a1a3090a3e3f7203";
        hash = "sha256-WGIZ3OgeGkQWEzc/m0/Moo9Qgr3vg4dFfQhba2vx0do=";
      };
      patches = [];
    }))
    qt6.qtbase
    dfl-ipc
    dfl-utils
    dfl-applications
    dfl-login1
  ]
  ++ lib.optionals mpvSupport [ mpv ];

  mesonFlags = [
    (lib.mesonOption "dynpath" "${placeholder "out"}/var/lib/qtgreet")
  ];

  NIX_LDFLAGS = "-lwayqt-utils-qt6";

  meta = {
    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
    changelog = "https://gitlab.com/marcusbritanicus/QtGreet/-/blob/${finalAttrs.src.rev}/Changelog";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ arthsmn ];
    mainProgram = "qtgreet";
    platforms = lib.platforms.linux;
  };
})`

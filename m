From: "voidpumpkin" <voidpumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Thu, 06 Nov 2025 18:52:16 +0000
Message-ID: <428353.c3498917203@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3498917203
X-GitHub-Login: voidpumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have spent an evening trying to get this to work, sorry for no pr for now.

Biggest issue in the attempt was me not seeing the plasmashell logs, but bigscreen matrix channel helped me to find a workaround - to manualy run plasmashell in terminal using 
```nix
plasmashell --replace -p org.kde.plasma.bigscreen
```

That ultimately helped to find any issues.
Here are the nix files:

```
cat /etc/nixos/plasma-bigscreen-custom.nix
{
  mkKdeDerivation,
  lib,
  fetchFromGitLab,
  pkg-config,
  ki18n,
  kdeclarative,
  kcmutils,
  knotifications,
  kio,
  kwayland,
  kwindowsystem,
  plasma-workspace,
  qtmultimedia,
  bluez-qt,
  qtwebengine,
  plasma-nano,
  plasma-nm,
  milou,
  kscreen,
  kdeconnect-kde,
}:
mkKdeDerivation {
  pname = "plasma-bigscreen";
  version = "unstable-2025-11-06";

  src = fetchFromGitLab {
    domain = "invent.kde.org";
    owner = "plasma";
    repo = "plasma-bigscreen";
    rev = "bf471fbf9a03d6e44918d1932d148f17aabe8fff";
    hash = "sha256-rwiL+FWjBz2Lmk1q1V/vUZVtUU7iCrGj+VwS1KwZFjE=";
  };

  extraNativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    ki18n
    kdeclarative
    kcmutils
    knotifications
    kio
    kwayland
    kwindowsystem
    plasma-workspace
    qtmultimedia
    bluez-qt
    qtwebengine
    plasma-nano
    plasma-nm
    milou
    kscreen
    kdeconnect-kde
  ];
  
  postPatch = ''
    substituteInPlace bin/plasma-bigscreen-wayland.in \
      --replace @KDE_INSTALL_FULL_LIBEXECDIR@ "${plasma-workspace}/libexec"

    # Plasma version numbers are required to match, but we are building an
    # unreleased package against a stable Plasma release.
    substituteInPlace CMakeLists.txt \
      --replace-fail 'set(PROJECT_VERSION "6.4.80")' 'set(PROJECT_VERSION "${plasma-workspace.version}")'
  '';

  preFixup = ''
    wrapQtApp $out/bin/plasma-bigscreen-wayland
  '';

  passthru.providedSessions = [
    "plasma-bigscreen-wayland"
  ];

  meta = {
    license = lib.licenses.gpl2Plus;
  };
}
```

```nix
{ config, pkgs, ... }:
let
  plasma-tv = pkgs.callPackage ./plasma-bigscreen-custom.nix {
    kcmutils = pkgs.kdePackages.kcmutils;
    kdeclarative = pkgs.kdePackages.kdeclarative;
    ki18n = pkgs.kdePackages.ki18n;
    kio = pkgs.kdePackages.kio;
    knotifications = pkgs.kdePackages.knotifications;
    kwayland = pkgs.kdePackages.kwayland;
    kwindowsystem = pkgs.kdePackages.kwindowsystem;
    mkKdeDerivation = pkgs.kdePackages.mkKdeDerivation;
    qtmultimedia = pkgs.kdePackages.qtmultimedia;
    plasma-workspace = pkgs.kdePackages.plasma-workspace;
    bluez-qt = pkgs.kdePackages.bluez-qt;
    qtwebengine = pkgs.kdePackages.qtwebengine;
    plasma-nano = pkgs.kdePackages.plasma-nano;
    plasma-nm = pkgs.kdePackages.plasma-nm;
    milou = pkgs.kdePackages.milou;
    kscreen = pkgs.kdePackages.kscreen;
    kdeconnect-kde = pkgs.kdePackages.kdeconnect-kde;
  };
in
{
  #here i listed only relevant lines
  xdg.portal.configPackages = [ plasma-tv ];
  services.displayManager.sessionPackages = [
      plasma-tv
  ];
  environment.systemPackages = [
      plasma-tv
  ];
  # fixes homescreen not being focused after quiting app or on boot
  environment.plasma6.excludePackages = with pkgs; [
   kdePackages.xwaylandvideobridge
];
# for when you get it working
#      defaultSession = "plasma-bigscreen-wayland";
}
```

Note: ~~i dont know if none or all propagatedBuildInputs are needed yet, have not tested them.~~ removed propagatedBuildInputs not needed

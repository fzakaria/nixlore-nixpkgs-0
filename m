From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Pantheon updates 2025-11-15
Date: Sun, 16 Nov 2025 09:57:58 +0000
Message-ID: <461908.c3538476430@nixpkgs.nixlore.dev>
In-Reply-To: <461908@nixpkgs.nixlore.dev>
References: <461908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461908#issuecomment-3538476430
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the slow start is caused by xdg-desktop-portal-pantheon, and weirdly after trying to reverting gtk4 to 4.18 and the slow start is gone, hopefully I've done it right:

This is based on https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1454819862.
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  nix-update-script,
  meson,
  ninja,
  pkg-config,
  vala,
  wrapGAppsHook4,
  glib,
  granite7,
  gsettings-desktop-schemas,
  gtk4,
  pantheon-wayland,
  systemd,
  xorg,
  fetchurl,
  replaceDependency,
}:

let
  gtk4' = gtk4.overrideAttrs {
    version = "4.18.6";
    src = fetchurl {
      url = "mirror://gnome/sources/gtk/4.18/gtk-4.18.6.tar.xz";
      hash = "sha256-4YF8ZQ3cMmH5qDRbOyKial2ArxVGMN7cA8x77O//0Po=";
    };
  };
  replaceDependencies =
    drv: replaceList:
    builtins.foldl' (
      acc: deps: replaceDependency (deps // { drv = acc; })
    ) (lib.getDev drv) replaceList;
  substGtk = builtins.map (
    drv:
    if drv == gtk4 then
      gtk4'
    else
      replaceDependencies drv [
        {
          oldDependency = gtk4.dev;
          newDependency = gtk4'.dev;
        }
        {
          oldDependency = gtk4.out;
          newDependency = gtk4'.out;
        }
      ]
  );
in
stdenv.mkDerivation rec {
  pname = "xdg-desktop-portal-pantheon";
  version = "8.0.4";

  src = fetchFromGitHub {
    owner = "elementary";
    repo = "portals";
    rev = version;
    sha256 = "sha256-I0GsdpaH4SoOVPLLZa0da8+rwmJs1HtLrhkglNmYtrQ=";
  };

  nativeBuildInputs = substGtk [
    meson
    ninja
    pkg-config
    vala
    wrapGAppsHook4
  ];

  buildInputs = substGtk [
    glib
    granite7
    gsettings-desktop-schemas
    gtk4
    pantheon-wayland
    systemd
    xorg.libX11
  ];

  mesonFlags = [
    "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
  ];

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = with lib; {
    description = "Backend implementation for xdg-desktop-portal for the Pantheon desktop environment";
    homepage = "https://github.com/elementary/portals";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    teams = [ teams.pantheon ];
  };
}
```

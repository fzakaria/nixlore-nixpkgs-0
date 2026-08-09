From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonplus: 0.5.21 -> 0.6.5
Date: Sun, 09 Aug 2026 16:21:37 +0000
Message-ID: <545245.r4891852757@nixpkgs.nixlore.dev>
In-Reply-To: <545245@nixpkgs.nixlore.dev>
References: <545245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545245#pullrequestreview-4891852757
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[There's a new major version out.](https://github.com/Vysp3r/ProtonPlus/releases/tag/v0.6.0). Here's a working derivation, please apply this.

``` nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  nix-update-script,
  desktop-file-utils,
  wrapGAppsHook4,
  meson,
  ninja,
  pkg-config,
  vala,
  glib,
  glib-networking,
  gtk4,
  json-glib,
  libadwaita,
  libarchive,
  libgee,
  libsoup_3,
  appstream,
  libnotify,
  sdl3,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "protonplus";
  version = "0.6.0";

  src = fetchFromGitHub {
    owner = "Vysp3r";
    repo = "protonplus";
    tag = "v${finalAttrs.version}";
    hash = "sha256-YkoWKUeAG5ZUqs42sHYT5+tj7JKvYm9q3LodPs2RQos=";
  };

  nativeBuildInputs = [
    desktop-file-utils
    meson
    ninja
    pkg-config
    vala
    wrapGAppsHook4
  ];

  buildInputs = [
    glib
    glib-networking
    gtk4
    json-glib
    libadwaita
    libarchive
    libgee
    libsoup_3
    appstream
    sdl3
    libnotify
  ];

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    mainProgram = "protonplus";
    description = "Simple Wine and Proton-based compatibility tools manager";
    homepage = "https://github.com/Vysp3r/ProtonPlus";
    changelog = "https://github.com/Vysp3r/ProtonPlus/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ getchoo ];
    platforms = lib.platforms.linux;
  };
})

```

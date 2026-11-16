From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raphael-xiv: 0.28.6 -> 0.29.2
Date: Mon, 16 Nov 2026 23:53:38 +0000
Message-ID: <589181.c6933035005@nixpkgs.nixlore.dev>
In-Reply-To: <589181@nixpkgs.nixlore.dev>
References: <589181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589181#issuecomment-6933035005
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Are you on non-NixOS? Seems to be working for me without any of those libs. Tested Wayland/XWayland. Then again, I'm not a regular user of the app, so I could be missing what's not working.

https://github.com/user-attachments/assets/a3e4f5f6-50b5-468c-9419-64a201cbead8

This is the expression:
``` nix
{
  lib,
  fetchFromGitHub,
  cairo,
  copyDesktopItems,
  gdk-pixbuf,
  glib,
  gtk3,
  libsoup_3,
  libx11,
  makeDesktopItem,
  openssl,
  pkg-config,
  rustPlatform,
  webkitgtk_4_1,
  wrapGAppsHook3,
  xdotool,
}:
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "raphael-xiv";
  version = "0.29.2";

  src = fetchFromGitHub {
    owner = "KonaeAkira";
    repo = "raphael-rs";
    tag = "v${finalAttrs.version}";
    hash = "sha256-NYxm/Yzjk25wDs+BniknOjT4g5E9hEcH3C3PLYzWHtM=";
  };

  __structuredAttrs = true;

  nativeBuildInputs = [
    copyDesktopItems
    pkg-config
    wrapGAppsHook3
  ];

  buildInputs = [
    glib
    gdk-pixbuf
    cairo
    gtk3
    libsoup_3
    openssl
    webkitgtk_4_1
    xdotool
    libx11
  ];

  cargoHash = "sha256-FjmKmC6yggzSXGY9ykojFoat9jd5ZPXDoM9uOEC3gTg=";

  preInstall = ''
    mkdir -p "$out/share/icons/hicolor/64x64/apps"
    cp assets/favicon-64x64.png "$out/share/icons/hicolor/64x64/apps/raphael-xiv.png"
  '';

  cargoBuildFlags = [
    "--package"
    "raphael-gui"
    "--package"
    "raphael-cli"
  ];

  desktopItems = [
    (makeDesktopItem {
      name = finalAttrs.pname;
      comment = finalAttrs.meta.description;
      desktopName = "Raphael XIV";
      exec = "raphael-gui";
      icon = "raphael-xiv";
    })
  ];

  meta = {
    description = "Crafting macro solver for Final Fantasy XIV";
    homepage = "https://github.com/KonaeAkira/raphael-rs";
    changelog = "https://github.com/KonaeAkira/raphael-rs/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ hekazu ];
    platforms = lib.platforms.linux;
    mainProgram = "raphael-gui";
  };
})

```

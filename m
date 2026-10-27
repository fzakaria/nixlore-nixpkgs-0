From: "Nomadcxx" <Nomadcxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gslapper: init at 1.4.0
Date: Tue, 27 Oct 2026 08:06:10 +0000
Message-ID: <483358.c6436800259@nixpkgs.nixlore.dev>
In-Reply-To: <483358@nixpkgs.nixlore.dev>
References: <483358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483358#issuecomment-6436800259
X-GitHub-Login: Nomadcxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nikolaizombie1, gSlapper dev here. Sorry this one sat for so long. A few things have changed since January so I put together an updated package.nix:

- Bumped to 1.5.2, with `tag = "v${finalAttrs.version}"` so the version itself drops the `v`
- License is now `gpl3Only`, gSlapper moved off MIT in 1.5.0
- Build tools moved to `nativeBuildInputs`, libraries to `buildInputs`, and `strictDeps` on
- Swapped `wrapGAppsHook4` for `wrapGAppsNoGuiHook`, which wraps the binary with the GStreamer plugin path. Without it my guess is gstreamer can't find its plugins on NixOS
- Added `gst-libav` so H.264 mp4s decode
- Tidied the description for the nixpkgs style checks and set platforms to linux

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  wayland-scanner,
  wrapGAppsNoGuiHook,
  wayland,
  wayland-protocols,
  libglvnd,
  systemd,
  gst_all_1,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "gslapper";
  version = "1.5.2";

  src = fetchFromGitHub {
    owner = "Nomadcxx";
    repo = "gSlapper";
    tag = "v${finalAttrs.version}";
    hash = "sha256-0ncnkWWHdHfXiVE8T5YwNCfkhvddfrB7LwfTsuwBTaY=";
  };

  strictDeps = true;

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    wayland-scanner
    wrapGAppsNoGuiHook
  ];

  buildInputs = [
    wayland
    wayland-protocols
    libglvnd
    systemd
  ]
  ++ (with gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-good
    gst-plugins-bad
    gst-libav
  ]);

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Wayland wallpaper daemon for static images and video using GStreamer";
    longDescription = ''
      gSlapper is a wallpaper utility for Wayland that combines the best of
      swww and mpvpaper by allowing both static and video wallpapers. It uses
      GStreamer instead of libmpv, making it more efficient and NVIDIA
      friendly for Wayland.
    '';
    homepage = "https://github.com/Nomadcxx/gSlapper";
    changelog = "https://github.com/Nomadcxx/gSlapper/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [
      nikolaizombie1
    ];
    mainProgram = "gslapper";
    platforms = lib.platforms.linux;
  };
})
```

I built it against nixos-unstable on x86_64-linux and checked the wrapper picks up the plugins. Would you be able to apply this when you get a chance?

Tracking on our side in Nomadcxx/gSlapper#37.

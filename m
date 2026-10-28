From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 09:30:42 +0000
Message-ID: <579810.c6465444716@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6465444716
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into the inputs for Pianoteq:
{
  lib,
  stdenv,
  alsa-lib,
  autoPatchelfHook,
  copyDesktopItems,
  curl,
  freetype,
  htmlq,
  jq,
  libglvnd,
  librsvg,
  makeDesktopItem,
  makeWrapper,
  p7zip,
  gnutar,
  writeShellScript,
}:

And for Reaper:
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  undmg,

  alsa-lib,
  curl,
  gtk3,
  lame,
  libxml2_13,
  libjack2,
  ffmpeg-headless,
  vlc,
  xdg-utils,
  xdotool,
  which,
  openssl,

  jackSupport ? stdenv.hostPlatform.isLinux,
  jackLibrary ? libjack2, # Another option is "pipewire.jack"
  pulseaudioSupport ? stdenv.hostPlatform.isLinux,
  libpulseaudio,
}:

The only library in common seems to be alsa-lib and not libjack2? Pinging @nick-linux8 just in case.

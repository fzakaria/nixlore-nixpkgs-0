From: "Xdavius" <Xdavius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Sun, 19 Apr 2026 22:02:02 +0000
Message-ID: <508497.c4276912893@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#issuecomment-4276912893
X-GitHub-Login: Xdavius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like an upstream issue potentially. Maybe see if it works on a new install temporarily, backing up the prefix so you don't lose data. There was supposedly problems detecting the app whenever it got updated that should've been fixed.

Hi,

I'm still searching...
I can't reproduce the issue on FHS based distro (Debian and Arch) so it's not an upstream issue.
Nix or package issue ?

Tried to add lots of bin in the faugus FHS. This is the same method I used to fix Lutris on my side.

Also, I using our nix based distro (glf-os) based on flakes. 

Here is the repo :

https://framagit.org/gaming-linux-fr/glf-os/glf-os

Maybe it's an issue on our side also... I have to try on a pure nix-os to be sure...

I'm using a free2play game to test the EA launcher.

My previous fix for Lutris, was also working for Faugus. The issue was that proton-ge wasn't downloaded and extracted so installing launcher failed. I had on Lutris also the same problem with EAAPP who wasn't able to launch games. Exactly the same issue but my previous fix doesn't work anymore with the pkg upgrade.


```{ lib, config, pkgs, pkgs-unstable, ... }:

let
  commonPkgs = pkgs: with pkgs-unstable; [
  libadwaita
  gtk4
  gamemode
  mesa
  pkgsi686Linux.mesa
  vulkan-loader
  pkgsi686Linux.vulkan-loader
  vulkan-tools
  mangohud
  pkgsi686Linux.mangohud
  vkbasalt
  wineWow64Packages.staging
  proton-ge-bin curl
  wget
  gnutar
  xz
  bzip2
  gzip
  ];

  
  fauguslauncher = pkgs-unstable.faugus-launcher.overrideAttrs (old: {
  nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
    pkgs.makeWrapper
  ];

  postFixup = (old.postFixup or "") + ''
    wrapProgram $out/bin/faugus-launcher \
      --prefix PATH : ${pkgs.lib.makeBinPath (commonPkgs pkgs)} \
      --set PYTHONPATH "${pkgs-unstable.faugus-launcher}/${pkgs.python3.sitePackages}"
  '';
});

in
{
  environment.systemPackages = [
    fauguslauncher
    (pkgs-unstable.lutris.override {
    #  extraLibraries = p: [
    #    p.libadwaita
    #    p.gtk4
    #    p.gamemode.lib
    #  ];

      extraPkgs = commonPkgs;
    })
  ];

programs.gamemode.enable = true;

system.activationScripts.gaming-fhs = let
  gamemode = pkgs-unstable.gamemode;
  vkbasalt = pkgs-unstable.vkbasalt;
in ''
  echo "[gaming-fhs] setting up compatibility layer..."

  mkdir -p /usr/lib
  mkdir -p /usr/share/vulkan/implicit_layer.d

  # gamemode libs
  for f in ${gamemode}/lib/libgamemode.so* ${gamemode}/lib/libgamemodeauto.so*; do
    [ -e "$f" ] && ln -sf "$f" /usr/lib/
  done

  # vkBasalt Vulkan layer (clean)
  ln -sf "${vkbasalt}/share/vulkan/implicit_layer.d/vkBasalt.json" \
    /usr/share/vulkan/implicit_layer.d/vkBasalt.json

  # vkBasalt lib (legacy)
  if [ -f "${vkbasalt}/lib/libvkbasalt.so" ]; then
    ln -sf "${vkbasalt}/lib/libvkbasalt.so" /usr/lib/libvkbasalt.so
  fi

  echo "[gaming-fhs] ready"
'';
}```

This was a work in progress (but functional) to fix the issues. But we wanted to upgrade Faugus-launcher and I have found your PR.

Maybe you can have an idea.

Best regards.

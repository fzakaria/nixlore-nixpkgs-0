From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 27 Apr 2026 20:47:09 +0000
Message-ID: <479368.c4330341381@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4330341381
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] _somewhat_ declare what's on your system. If you have to imperatively install the flatpak there'll be components that aren't even named in the configuration file

FWIW you could use [`nix-flatpak`](https://github.com/gmodena/nix-flatpak) for that:
```nix
{ pkgs, lib, ... }:
{
  services.flatpak.packages = lib.singleton rec {
    appId = "com.hypixel.HytaleLauncher";
    sha256 = "0ny8bqb0kklz1sg43ip45hhj2avai2zhdsiw244zk6qsfa2cnqj2";
    bundle = toString (
      pkgs.fetchurl {
        url = "https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak";
        inherit sha256;
      }
    );
  };
}
```
(for the record I haven't tested this but fairly certain it works however you'd have to update the hash now and again)

Or, even simpler, just write a oneshot job for that:
```nix
{ config, pkgs, ... }:
{
  systemd.services.install-hytale-launcher = {
    after = [ "network-online.target" ];
    serviceConfig = {
      Type = "oneshot";
      PrivateTmp = true;
      User = "flatpak";
    };
    path = [
      config.services.flatpak.package
      pkgs.coreutils
      pkgs.curl
    ];
    script = ''
      if ! flatpak info com.hypixel.HytaleLauncher; then
        tmp=`mktemp /tmp/XXXXX.flatpak`
        curl -o $tmp https://launcher.hytale.com/builds/release/linux/amd64/hytale-launcher-latest.flatpak
        flatpak install --noninteractive --bundle $tmp
      fi
    '';
  };
}
```
(again, untested)

But you get the point, if your goal is "I want to declare Hytale *somehow somewhere* in `configuration.nix`", you have options already...

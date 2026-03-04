From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Wed, 04 Mar 2026 21:35:34 +0000
Message-ID: <493446.c4000447085@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-4000447085
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hustlerone Here is my config:

```nix
let
  unlock_script = pkgs.writeShellScript "14c3" (builtins.readFile ../../files/14c3);
  modemmanager = pkgs.modemmanager.overrideAttrs (old: rec {
    version = "1.24.2";
    src = pkgs.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "mobile-broadband";
      repo = "ModemManager";
      rev = version;
      hash = "sha256-rBLOqpx7Y2BB6/xvhIw+rDEXsLtePhHLBvfpSuJzQik=";
    };
  });
in
  networking.modemmanager.fccUnlockScripts = [
    {
      id = "14c3:4d75";
      # path = "/home/brian/nix-deploys/14c3";
      path = "${unlock_script}";
    }
  ];
  networking.modemmanager.package = modemmanager;

  systemd.services.ModemManager = {
    enable = pkgs.lib.mkForce true;
    path = [
      pkgs.libqmi
      pkgs.gawk
      pkgs.xxd
    ]; # required by fcc-unlock-script
    wantedBy = [
      "multi-user.target"
      "network.target"
    ];
  };
}
```

Where files/14c3 is a script I downloaded from git or somewhere. Different modems will require different scripts.

Suspect this is the script here:

https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/main/data/dispatcher-fcc-unlock/14c3?ref_type=heads

Probably could reference git directly instead of saving my own copy. But I didn't do that.

Wonder if I really need to override enable and wantedBy under `systemd.services.ModemManager`. I think I needed these once upon a time, not sure if that is still the case.

Looking at my config, am a bit puzzled, I don't appear to set `networking.modemmanager.enable` anywhere. But it is acting like the value is True, and installing stuff like the unlock scripts anyway.

LATER: Oh, I think NetworkManager changes the default:
https://github.com/NixOS/nixpkgs/blob/1e45140335f0fc542edb6dddc09ebc9079929e83/nixos/modules/services/networking/networkmanager.nix#L689

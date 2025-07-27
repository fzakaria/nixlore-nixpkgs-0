From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 22:48:13 +0000
Message-ID: <428930.c3124772097@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124772097
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, since it doesn't happen for me. https://github.com/NixOS/nixpkgs/pull/408664 fixed it for me.
This is my config:

```nix
  sops.secrets."syncthing/certpem" = {
    owner = config.services.syncthing.user;
    group = config.services.syncthing.group;
  };

  sops.secrets."syncthing/keypem" = {
    owner = config.services.syncthing.user;
    group = config.services.syncthing.group;
  };

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    guiAddress = "0.0.0.0:8384";
    dataDir = config.hostSpec.home;
    user = config.hostSpec.username;
    group = config.users.users.${config.hostSpec.username}.group;
    cert = config.sops.secrets."syncthing/certpem".path;
    key = config.sops.secrets."syncthing/keypem".path;

    settings = {
      gui = {
        user = config.hostSpec.username;
        password = "hash";
      };
      folders = {
      };
    };
  };
```

From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Mon, 10 Nov 2025 09:14:13 +0000
Message-ID: <459159.c3510355816@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3510355816
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown I ried it from scratch with this config:
```nix
{ config, pkgs, lib, ... }:

{
  config = {
    ####################### Networking #######################
    networking.firewall = {
      allowedTCPPorts = [ config.services.immich.port ];
      allowedUDPPorts = [];
    };

    ####################### Services #######################
    services.immich = {
      enable = true;
      port = 8080;
      host = "0.0.0.0";
      environment = { TZ = "Europe/Berlin"; };
      database = {
        enable = true;
        createDB = true;
      };
    };
    systemd = {
      tmpfiles.rules = [
        "d /var/cache/immich/matplotlib 0700 immich immich -"
      ];
      services = {
        immich-machine-learning = {
          environment = {
            MPLCONFIGDIR = "/var/cache/immich/matplotlib";
          };
        };
      };
    };

    ####################### Packages #######################
    environment = {
      systemPackages = [
        pkgs.immich
        pkgs.exiftool
      ];
    };
  };
}
```
But not via VM, via LXC container. I don't use often VMs.
Differences to the original container:
- Not using NFS for libraries
- It's now an unprivileged container
- Uses new and internal DB
- No settings are changed

I had trouble with the vector extension but I ignored that. The errors that I posted here I can't see in the log.
Then I switched the face modell from `buffalo_l`to `antelopev2` and redo all face detections -> all are fine.
I switched also the search modell from `ViT-B-32__openai` to `ViT-L-16-SigLIP2-384__webli` and redo the smart search task -> all are fine.
Now the question: why?
I want to keep my external server and the data there, why this doesn't work?

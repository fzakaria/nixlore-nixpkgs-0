From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: systemd-homed user session is not recognized
Date: Thu, 20 Aug 2026 03:18:24 +0000
Message-ID: <488811.c5350934415@nixpkgs.nixlore.dev>
In-Reply-To: <488811@nixpkgs.nixlore.dev>
References: <488811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488811#issuecomment-5350934415
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reedrw try the following setting:

```nix
  systemd.services.polkit.serviceConfig = {
    CapabilityBoundingSet = [ "CAP_DAC_READ_SEARCH" ];
    AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ];
  };
```

From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Wed, 27 May 2026 19:39:42 +0000
Message-ID: <524488.c4558054853@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4558054853
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the path is hardcoded somewhere:
```
╰─λ steam
/run/current-system/sw/bin/steam: line 156: /run/wrappers/bin/../bin/bwrap: No such file or directory
```

For testing I used:
```nix
      modules = [
        "${flakes.nixpkgs-pr-524488}/steam.nix"
        {
          disabledModules = [ "${flakes.nixpkgs}/nixos/modules/programs/steam.nix" ];
          chaotic.nyx.overlay.enable = false;
        }
      ];
```

Where this was added to the flake inputs:
```nix
    nixpkgs-pr-524488 = {
      url = "github:Kalkaro/nixpkgs/steam-remove-bwrap-wrapper?dir=nixos/modules/programs";
      flake = false;
    };
```

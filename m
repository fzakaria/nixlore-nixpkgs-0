From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:36:23 +0000
Message-ID: <545814.r4888384101@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#pullrequestreview-4888384101
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this PR overall, have been running a very similar hand-spun configuration on NixOS, and it has been very stable.

As for auto updating (partially in response to @Skyb0rg007), one in-between option (other than supporting the OTA directly through some wierd hack) would be recommend/documenting using the flake as the input:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    freenet-core.url = "github:freenet/freenet-core";
    freenet-core.inputs.nixpkgs.follows = "nixpkgs";
  };
  outputs = {nixpkgs, ...} @ inputs: {
    nixosConfigurations.example = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ({pkgs, ...}: {
          services.freenet-core.package = inputs.freenet-core.packages.${pkgs.system}.freenet;
        })
      ];
    };
  };
}
```
combined with running this script to update just freenet:
```bash
nix flake update freenet-core && nixos-rebuild switch
```

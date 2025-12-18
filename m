From: "thislooksfun" <thislooksfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build aarch64-linux flake
Date: Thu, 18 Dec 2025 04:36:22 +0000
Message-ID: <471282.c3668330021@nixpkgs.nixlore.dev>
In-Reply-To: <471282@nixpkgs.nixlore.dev>
References: <471282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471282#issuecomment-3668330021
X-GitHub-Login: thislooksfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll want `--no-reexec` and to use `build` not `switch` at a minimum - start there.

Nope, same error.

> You may also need to set up binfmt depending on how your config is structured (emulated compilation vs cross-compilation). To answer that further, we'd need to see your config.

It is native compilation. I am running all the commands on the target device. I took a working nixos 25.11 setup (`nixos-rebuild` works normally using the `/etc/nixos` files) on a Raspberry Pi 3B+, copied the `/etc/nixos/configuration.nix` and `hardware-configuration.nix` into the flake repo, and made a super basic flake for the system:

```nix
{
  description = "The broken setup";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };
  outputs = {
    self,
    nixpkgs,
  }:
  {
    nixosConfigurations.broken = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      specialArgs = {
        inherit self;
      };
      modules = [
        ./systems/broken/configuration.nix
      ];
    };
  };
}
```

The exact same configuration outside of the flake setup worked perfectly. Additionally, I also have another nixos system (x86, not shown) that uses the same setup and it is working perfectly. Same flake file, same commands, zero problems.

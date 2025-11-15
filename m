From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprlandPlugins.hy3: Will not load on unstable because it has not been built against 0.52.x of Hyprland
Date: Sat, 15 Nov 2025 05:21:11 +0000
Message-ID: <461697.c3536012718@nixpkgs.nixlore.dev>
In-Reply-To: <461697@nixpkgs.nixlore.dev>
References: <461697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461697#issuecomment-3536012718
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so here you're on hy3, but you're trying to use hyprland 0.52.x, so you're not doing what your own comment says to do, since it doesn't look like hy3 has a version 0.52.x yet. is my understanding correct?

This code snippet is adapted from hy3's README. And believe it or not, hyrpm does manage to build hy3 successfully against Hyprland 0.52.1 on Arch Linux, despite the latest hy3 release being for 0.51.0. So this isn't a mere matter of upstream not having packaged for 0.52.1 yet. It is possible for hl0.51.0 of hy3 to run with 0.52.1 of Hyprland. I actually managed to get it to. I rebuilt my flake, specifically this version:

```nix
# flake.nix

{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  # use the github shorthand with the tag; this resolves Git refs more reliably
  hyprland.url = "github:hyprwm/Hyprland/v0.52.1?submodules=1";
    # where 0.52.1 is the hyprland release version
    # or "github:hyprwm/Hyprland?submodules=1" to follow the development branch

    hy3 = {
      url = "github:outfoxxed/hy3/hl0.51.0"; # where {version} is the hyprland release version
      # or "github:outfoxxed/hy3" to follow the development branch.
      # (you may encounter issues if you dont do the same for hyprland)
      inputs.hyprland.follows = "hyprland";
    };
  };

  outputs = { nixpkgs, home-manager, hyprland, hy3, ... }: {
    # expose the hy3 package from the hy3 input so it can be built directly
    packages.x86_64-linux.hy3 = hy3.packages.x86_64-linux.hy3;

    # also set the defaultPackage for this system to hy3 for convenience
    defaultPackage.x86_64-linux = hy3.packages.x86_64-linux.hy3;

    homeConfigurations."fusion809@nixos" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      modules = [
        hyprland.homeManagerModules.default

        {
          wayland.windowManager.hyprland = {
            enable = true;
            plugins = [ hy3.packages.x86_64-linux.hy3 ];
          };
        }
      ];
    };
  };
}
```

with `nix build .#hy3 && nix profile install /path/to/flake#hy3` and then including one of the built paths' libhy3.so in hyprland.conf as a `plugin = ` line, caused hy3 to load perfectly. Consequently, even on NixOS, I do know that hy3 hl0.51.0 can build against 0.52.1 of Hyprland and work with it perfectly fine.

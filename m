From: "reilandeubank" <reilandeubank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: installation not wokring anymore due to removed 'webkitgtk_4_0' dependency
Date: Sun, 26 Oct 2025 18:03:32 +0000
Message-ID: <454151.c3448737730@nixpkgs.nixlore.dev>
In-Reply-To: <454151@nixpkgs.nixlore.dev>
References: <454151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454151#issuecomment-3448737730
X-GitHub-Login: reilandeubank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this same issue, and was able to fix my own setup by editing my flake. The same notes about security risks apply, but this hopefully shouldn't be as severe as I am only overlaying the old version of `webkitgtk`. Use this at your own risk and ensure you understand what is being changed.

In your `flake.nix`:

```nix
{
  description = "My flake";

  inputs = {
    # Existing unstable nixpkgs used for the rest of the system
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    # Pin an older nixpkgs that still contains webkitgtk_4_0
    nixpkgs-25-05.url = "github:NixOS/nixpkgs/nixos-25.05";

    # The rest of your inputs...
  };

  outputs = {
    nixpkgs,
    nixpkgs-25-05, # Make the old version of nixpkgs available to use in your outputs
    ...
  } @ inputs: {
    # Add an overlay for injecting webkitgtk 4.0 into citrix_workspace
    overlays.default = final: prev: let
      old = import nixpkgs-25-05 {
        system = prev.stdenv.hostPlatform.system or prev.system;
        config = {allowUnfree = true;};
      };
    in {
      citrix_workspace = prev.citrix_workspace.overrideAttrs (oa: {
        # 1) feed legacy WebKitGTK 4.0 to satisfy libwebkit2gtk-4.0.so.37 & libjavascriptcoregtk-4.0.so.18
        buildInputs = (oa.buildInputs or []) ++ [old.webkitgtk_4_0];
        # 2) unmark the package as broken so evaluation proceeds
        meta = (oa.meta or {}) // {broken = false;};
      });
    };

    # Existing nixosConfigurations
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      specialArgs = {inherit inputs;};
      modules = [
        ({...}: {
          # Add this overlay and allow Unfree packages if you haven't already:
          nixpkgs.overlays = [inputs.self.overlays.default];
          nixpkgs.config = {
            allowUnfree = true;
          };
        })
        # Existing configuration.nix
        ./configuration.nix
      ];
    };
  };
}

```

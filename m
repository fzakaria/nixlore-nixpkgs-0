From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Sun, 11 Oct 2026 14:51:46 +0000
Message-ID: <571418.c6110263164@nixpkgs.nixlore.dev>
In-Reply-To: <571418@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#issuecomment-6110263164
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using flakes, you can use this minimal setup to set up photocraft. Of course, you can add another 'craft' application and extend it with the fonts, like you can see below.
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-photocraft = {
      url = "github:Cleboost/nixpkgs/photocraft-0.3.0";
      flake = false;
    };

    nixpkgs-craft-fonts = {
      url = "github:Cleboost/nixpkgs/craft-fonts-0.1.0";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";

      # Inject craftFonts into the photocraft set.
      pkgsCraftFonts = import inputs.nixpkgs-craft-fonts { inherit system; };
      injectCraftFonts = final: prev: {
        craftFonts = pkgsCraftFonts.craftFonts;
      };

      pkgsPhotocraft =
        (import inputs.nixpkgs-photocraft { inherit system; }).extend injectCraftFonts;

      # Expose it under its upstream attribute name.
      photocraftOverlay = final: prev: {
        photocraft = pkgsPhotocraft.photocraft;
      };
    in {
      nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          { nixpkgs.overlays = [ photocraftOverlay ]; }
          ({ pkgs, ... }: {
            # or users.users.<you>.packages
            environment.systemPackages = [ pkgs.photocraft ];
          })
        ];
      };

      # Optional: test without rebuilding the system.
      packages.${system}.photocraft = pkgsPhotocraft.photocraft;
    };
}
```

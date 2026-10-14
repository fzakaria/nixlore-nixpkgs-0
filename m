From: "laczek14" <laczek14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Wed, 14 Oct 2026 16:41:37 +0000
Message-ID: <554125.c6173391274@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6173391274
X-GitHub-Login: laczek14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 31\. For reference (I'm new to NixOS):
>      ```
>      $ uname -r
>      7.2.8
>      ```
>      
>      
>          
>            
>          
>      
>            
>          
>      
>          
>        
>      This builds successfully with `nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";`:
>      {
>        system.stateVersion = "26.05";
>        hardware.graphics = {
>          enable = true;
>          enable32Bit = true;
>        };
>        services.xserver.videoDrivers = [ "nvidia" ];
>        hardware.nvidia = {
>          modesetting.enable = true;
>          open = false;
>          nvidiaSettings = true;
>          # Fails with Kernel 7.2.x
>          # package = config.boot.kernelPackages.nvidiaPackages.stable;
>          # Workaround:
>          # - https://discourse.nixos.org/t/production-nvidia-failed-build-on-linux-7-2/79845/5
>          package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>            version = "595.99.02";
>            sha256_64bit = "sha256-6HR3lYv3YwcFSTJL1a1slI66btIQ5EAFs+/4SUD24ew=";
>            sha256_aarch64 = "sha256-CCqHZTN2KNOZ4yZp2rDcuRJp9pHfRw47k4m4dWnS/2w=";
>            openSha256 = "sha256-T36x/jx8yQ8l3LFp1rZIrTfcSwbGy8YSAvXOUSptpb4=";
>            settingsSha256 = "sha256-GYCcnxfKPrTCrsmd25sMyzfC5cqJQJx0c31haooyTYM=";
>            persistencedSha256 = "sha256-VyKtF/HdHPQrHHK6opSO69M72LmnGZtauuchj9uuje8=";
>          };
>        };
>      };

i personally went to the unstable branch for the kernel etc.
the config for reference``{
#more cache
# /etc/nixos/configuration.nix
  nixConfig = {
      extra-substituters = [
        #"http://binarycache.example.com"
        "https://nix-community.cachix.org"
        "https://cache.nixos.org/"
        "https://cache.nixos-cuda.org"
        "https://cuda-maintainers.cachix.org"
      ];
      extra-trusted-public-keys = [
        #"binarycache.example.com-1:dsafdafDFW123fdasfa123124FADSAD"
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      ];
    };
  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can change the word unstable to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
};
  
  outputs = inputs@{ self, nixpkgs, nixpkgs-unstable, nixpkgs-prerelease,stud, ... }: {
    # NOTE: 'nixos' is the default hostname
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
       modules = [
          {
            nixpkgs.overlays = [
              (final: prev: {
                unstable = import nixpkgs-unstable {
                   inherit (final) config;
                   inherit (final.stdenv.hostPlatform) system;
                };
            ];
          }
          ./configuration.nix
        ];
    };
  };
}``

`boot.kernelPackages = pkgs.unstable.linuxPackages_latest;`
this way i have both stable and unstable things on my system it's not supported but if it works. also the formatting maybe wrong because of my sloppy config simplification

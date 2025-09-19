From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {linyaps-box, linyaps}: init
Date: Fri, 19 Sep 2025 10:06:27 +0000
Message-ID: <442883.c3311555577@nixpkgs.nixlore.dev>
In-Reply-To: <442883@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883#issuecomment-3311555577
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local testing can install and run the application normally:
https://github.com/user-attachments/assets/ab616450-603e-4c35-8afa-dbc9601efbca
```nix
{
  #inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.nixpkgs.url = "git+file:///home/rewine/nixpkgs?depth=1";

  outputs = inputs@{ self, nixpkgs }: let 
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in {
    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [

        {
        imports = [ "${nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix" ];
        services.linyaps.enable = true;
   
        services.xserver = {
          enable = true;
          displayManager = {
            lightdm.enable = true;
          };
          desktopManager.lxqt.enable = true;
        };

        services.displayManager.autoLogin = {
          enable = true;
          user = "test";
        };

        time.timeZone = "Asia/Shanghai";
        i18n = {
          defaultLocale = "en_US.UTF-8";
          supportedLocales = [ "zh_CN.UTF-8/UTF-8" "en_US.UTF-8/UTF-8" ];
        };
        users.users.test = {
          isNormalUser = true;
          uid = 1000;
          extraGroups = [ "wheel" "networkmanager" ];
          password = "test";
        };
        virtualisation = {
          qemu.options = [ "-device intel-hda -device hda-duplex" ];
          cores = 8;
          memorySize = 8192;
          diskSize = 16384;
          resolution = { x = 1024; y = 768; };
        };
        system.stateVersion = "23.11";
      }];
    };
    packages.${system}.default = self.nixosConfigurations.vm.config.system.build.vm;
    apps.${system}.default = {
      type = "app";
      program = "${self.packages.${system}.default}/bin/run-nixos-vm";
    };
  };
}

```

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Thu, 26 Mar 2026 15:56:12 +0000
Message-ID: <501286.c4136179981@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4136179981
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got most of the stuff built. Though when starting a GNOME VM with:

flake.nix
```nix
{
  inputs.nixpkgs.url = "github:vitorpavani/nixpkgs/gnome-50-bump";
  outputs =
    inputs@{ self, nixpkgs }:
    {
      nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (
            { pkgs, ... }:
            {
              imports = [ "${inputs.nixpkgs}/nixos/modules/virtualisation/qemu-vm.nix" ];
              environment = {
                # enableDebugInfo = true;
                systemPackages = with pkgs; [
                ];
              };

              services.displayManager.gdm.enable = true;

              services.xserver = {
                enable = true;
                desktopManager.gnome = {
                  enable = true;
                  # debug = true;
                };
              };
              users.users.test = {
                isNormalUser = true;
                uid = 1000;
                extraGroups = [
                  "wheel"
                  "networkmanager"
                ];
                password = "test";
              };
              virtualisation = {
                qemu.options = [ "-device intel-hda -device hda-duplex" ];
                memorySize = 2048;
                diskSize = 8192;
              };
              system.stateVersion = "22.11";
            }
          )
        ];
      };
      packages.x86_64-linux.default = self.nixosConfigurations.vm.config.system.build.vm;
      apps.x86_64-linux.default = {
        type = "app";
        program = "${self.packages.x86_64-linux.default}/bin/run-nixos-vm";
      };
    };
}
```
The gdm greeter was not shown, instead it was automatically logged in as the gdm-greeter user (yes I did not enable autoLogin) :joy:

*Opening nautilus I saw `/run/gdm` as the `HOME` dir*

https://github.com/user-attachments/assets/8c845aaf-e32f-4370-9773-a86752fbfdab

*After locking the screen I saw `gdm-greeter` as the username and was unable to unlock*

https://github.com/user-attachments/assets/5ee31fc1-aded-469e-b12b-02c39a7e6105

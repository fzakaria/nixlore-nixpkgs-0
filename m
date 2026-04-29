From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Wed, 29 Apr 2026 08:24:39 +0000
Message-ID: <513984.c4342019327@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4342019327
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran an absolutely clean VM with the overridden version of krita and it's working in it, maybe there is something wrong in your krita config or font related config?

https://github.com/user-attachments/assets/f724c3b0-6860-4419-a5e9-8d77809addc3
```nix
{ pkgs, ... }: {

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  services.desktopManager.plasma6.enable = true;

  services.displayManager.autoLogin = {
    enable = true;
    user = "nixos";
  };

  users.users.nixos = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "video" ];
    initialPassword = "nixos";
  };

  virtualisation = {
    memorySize = 1024 * 16;
    cores = 8;
    diskSize = 1024 * 20;
    graphics = true;
  };

  hardware.graphics.enable = true;

  environment.systemPackages = with pkgs; [
    (pkgs.krita.override
      (prev: {
        krita-unwrapped = prev.krita-unwrapped.overrideAttrs (old: {
          src = builtins.fetchGit {
            url = "https://invent.kde.org/graphics/krita.git";
            rev = "a76387e515e6b28ceaf7a965db81f6321f0ea8f3";
          };
          version = "a76387-git";
        });
      }))
  ];

  system.stateVersion = "24.11";
}
```

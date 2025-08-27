From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.pygls: fails to import on nixos
Date: Wed, 27 Aug 2025 08:22:31 +0000
Message-ID: <437182.c3227260918@nixpkgs.nixlore.dev>
In-Reply-To: <437182@nixpkgs.nixlore.dev>
References: <437182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437182#issuecomment-3227260918
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**configuration.nix**
```
{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 8192; # Use 2048MiB memory.
      cores = 3;
    };
  };
  users.groups.alice = { };
  users.users.alice = {
    isSystemUser = true;
    password = "alice";
    group = "alice";
    extraGroups = [
      "wheel"
    ];
    shell = pkgs.bash;
    home = "/home/alice";
    createHome = true;
    packages = with pkgs; [
      tree
      tmux
      vim
      python313
      (python313.withPackages (ps: with ps; [ pygls ]))
    ];
  };
  system.stateVersion = "24.11"; # Did you read the comment?
}
```

```
nixos-rebuild build-vm --use-remote-sudo -I nixos-config=configuration.nix
```

The issue persists.

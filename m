From: "rdesaintleger" <rdesaintleger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Bridge member VLAN configurations lead to segfault
Date: Wed, 10 Sep 2025 12:32:34 +0000
Message-ID: <439240.c3274757158@nixpkgs.nixlore.dev>
In-Reply-To: <439240@nixpkgs.nixlore.dev>
References: <439240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439240#issuecomment-3274757158
X-GitHub-Login: rdesaintleger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, previous systemd from unstable channel (version 257.7) can be activated using the following snippet in configuration.nix:
```
  # to make this work, use the following command (followed by nix-channel --update) before nixos-rebuild
  # nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      unstable = import <nixos-unstable> {
        config = config.nixpkgs.config;
      };
    };
  };

  systemd.package = pkgs.unstable.systemd;
```
This will allow to wait for systemd to be updated in the nixos-25.05 channel. Once stable channel has fixed systemd, remove this snippet

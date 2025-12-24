From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Wed, 24 Dec 2025 20:04:21 +0000
Message-ID: <440681.c3690444895@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3690444895
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update, the nix build without AWS support produces an error:
```
       error: function 'anonymous lambda' called with unexpected argument 'withAWS'
       at /home/user/works/src-nix/nixpkgs/pkgs/tools/package-management/nix/modular/packaging/everything.nix:1:1:
            1| {
             | ^
            2|   lib,
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --dry-run' returned non-zero exit status 1.

```
Config:
```
  nixpkgs.overlays = [
    nix = super.nix.override { withAWS = false; };
  ];
```

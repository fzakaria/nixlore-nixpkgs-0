From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ckb-next 0.6.2 [missing dbusmenu-qt5, breaking change in last 24h]
Date: Fri, 19 Sep 2025 20:25:27 +0000
Message-ID: <444209.c3313715970@nixpkgs.nixlore.dev>
In-Reply-To: <444209@nixpkgs.nixlore.dev>
References: <444209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444209#issuecomment-3313715970
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A seemingly functional quick fix i did is to override the libdbusmenu dependency with libsForQt5.libdbusmenu from the stable 25.05 branch. This of course is an irrelevant to the issue temporary solution, but hopefully it helps someone who came here with the same problem. For example

flake.nix
```nix
inputs.nixpkgs-25-05.url = "github:NixOS/nixpkgs/nixos-25.05";
```
overlay module
```nix
{inputs, ...}: {
  nixpkgs.overlays = [
    (final: prev: {
      "2505" = import inputs.nixpkgs-25-05 {
        inherit (final) system config;
      };

      ckb-next = prev.ckb-next.override {
        libdbusmenu = final."2505".libsForQt5.libdbusmenu;
      };
    })
  ];
}
```

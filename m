From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixosTests: do not depend on nix by default
Date: Tue, 15 Sep 2026 07:59:42 +0000
Message-ID: <553728.c5676805151@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728#issuecomment-5676805151
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stuebinm that's also fixed by https://github.com/NixOS/nixpkgs/pull/561227

tested with adjustment of your example
```nix
let
  module =
    { pkgs, ... }:
    {
      boot.loader.grub.enable = false;
      fileSystems."/".fsType = "a";
      fileSystems."/".device = "a";

      containers.blahaj.path =
        (pkgs.nixos {
          boot.isContainer = true;
          # fileSystems."/".fsType = "a";
          # fileSystems."/".device = "a";
        }).toplevel;
    };

in
with import ./. { };
(nixos {
  imports = [ module ];
  # nix.enable = false;
  # nix.daemon.enable = false;
  boot.loader.grub.enable = false;
  fileSystems."/".fsType = "a";
  fileSystems."/".device = "a";
}).toplevel

```

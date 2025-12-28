From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] font-{{arabic,cursor,daewoo,dec,jis,misc}-misc,ibm-type1,misc-meltho}: refactor, move to pkgs/by-name and rename from xorg namespace
Date: Sun, 28 Dec 2025 09:58:21 +0000
Message-ID: <462085.c3694618746@nixpkgs.nixlore.dev>
In-Reply-To: <462085@nixpkgs.nixlore.dev>
References: <462085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462085#issuecomment-3694618746
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you sure it worked before that commit?
because evilwm doesn't depend on font-misc-misc:
```sh
$ nix why-depends nixpkgs#evilwm nixpkgs#font-misc-misc
this path will be fetched (3.34 MiB download, 4.12 MiB unpacked):
  /nix/store/hnzl29jyx2vr28sbmxigvc88nvdmjfrd-font-misc-misc-1.1.3
'flake:nixpkgs#evilwm' does not depend on 'flake:nixpkgs#font-misc-misc'
$ nix why-depends github:nixos/nixpkgs/nixos-23.11#evilwm github:nixos/nixpkgs/nixos-23.11#xorg.fontmiscmisc
this path will be fetched (3.34 MiB download, 4.13 MiB unpacked):
  /nix/store/lyg8v3spck1gmgrmwagnk4k0mfq0blbz-font-misc-misc-1.1.3
'github:nixos/nixpkgs/nixos-23.11#evilwm' does not depend on 'github:nixos/nixpkgs/nixos-23.11#xorg.fontmiscmisc'
```

edit:
oh it probably gets the font from the ones installed by `services.xserver.enable = true;`

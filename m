From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widevine-cdm: 4.10.3050.0 -> 4.10.3112.0 and update build process
Date: Sat, 26 Sep 2026 00:58:00 +0000
Message-ID: <553148.c5841738710@nixpkgs.nixlore.dev>
In-Reply-To: <553148@nixpkgs.nixlore.dev>
References: <553148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553148#issuecomment-5841738710
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How can I test this change on my aarch64 NixOS system? Currently I use an overlay for getting widevine-cdm on my machine, is it easy to make a new overlay with this change to test it?
>
> You have basically two options, either patch your nixpkgs (cf. https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs) with the PR patch: https://github.com/NixOS/nixpkgs/pull/553148.patch, or build the widevine-cdm package from this PR and overlay it into your nixpkgs, eg. with something like:
>
> ```nix
> let
>   pkgs = import <nixpkgs> {
>     overlays = [ (_: _: {
>       inherit (forkedPkgs) widevine-cdm;
>     }) ];
>   };
>   forkedPkgs = import (builtins.fetchTarball {
>     url = "https://github.com/fmbearmf/nixpkgs/archive/449c8b0fbcc87f228294bffad31c0020a6233335.zip";
>   }) { };
> in pkgs.nixos {
>   networking.hostName = "hostname";
>   # your conf
> }
> ```
>
> or, depending on how you build your configuration, you can also pass the overlay to [nixpkgs.overlays](https://search.nixos.org/options?channel=26.05&query=nixpkgs.overlays&type=options#show=option%253Anixpkgs.overlays).

Thanks @jlamur, I will have a go at this later on today via overlay so I can simply swap from current setup to this version

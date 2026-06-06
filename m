From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellijPlugins: move docs to wiki.nixos.org
Date: Sat, 06 Jun 2026 02:05:41 +0000
Message-ID: <525535.c4636962651@nixpkgs.nixlore.dev>
In-Reply-To: <525535@nixpkgs.nixlore.dev>
References: <525535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525535#issuecomment-4636962651
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @PerchunPak Hey I'm curious how one can override a plugin's version. Was attempting to do so with zjstatus so I can get a particular commit that fixes a [bug](https://github.com/dj95/zjstatus/issues/260) with widgets not being dynamically loaded; but when I tried I kept getting build errors:
> 
> Thank you for your interest in this! The plugins are wrapped in a helper derivation, so you need to override it like this
> 
> ```nix
> final: prev: {
>   zellijPlugins = prev.zellijPlugins // {
>     zjstatus = prev.zellijPlugins.wrapper "zjstatus" (
>       prev.zellijPlugins.zjstatus.unwrapped.overrideAttrs (
>         oldAttrs:
>         let
>           src = final.fetchFromGitHub {
>             owner = "dj95";
>             repo = "zjstatus";
>             rev = "17609e498f88e674b846b844b48ad1dc545fddcf";
>             hash = "sha256-/LsFGF0BAYdiVVQZ/8vjo6IXuSsYS+ueIWHN47NHEAc=";
>           };
>         in
>         {
>           version = "0-unstable-2026-06-03";
>           inherit src;
> 
>           cargoDeps = final.rustPlatform.fetchCargoVendor {
>             inherit src;
>             hash = "sha256-+UYNIPrRYUYwxHk227PDo5vdAqho8SMm80o7UqSdZ3g=";
>           };
>         }
>       )
>     );
>   };
> }
> ```
> 
> It looks very complicated, and that's just the nature of overlays. I am drafting this, as I am not sure where to put documentation on how to override a plugin. I've asked in the Matrix chat, but got no answer. Tomorrow, I will probably open a new PR that moves documentation to the nixpkgs manual or wiki.nixos.org (haven't decided yet).

Ah cool. I was wondering what I was missing 😭  And no problem in helping out! Started using Zellij recently and started looking at the plugins and wanted to see if anyone else had gotten any of them nixified.

Also gave the overlay a spin and it works perfectly 👍🏾 And regards to documentation.. probably would be best to put it over in the wiki; but that's just my opinion

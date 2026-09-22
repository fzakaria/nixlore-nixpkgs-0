From: "SaharaSurfer" <SaharaSurfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Tue, 22 Sep 2026 14:24:03 +0000
Message-ID: <474746.c5778259980@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-5778259980
X-GitHub-Login: SaharaSurfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me on 5.0.1.5 (installed with `nixpkgs-multiverse`)

Initially, I encountered this problem on version 5.0.0.5 and reported it on [NixOS Discourse](https://discourse.nixos.org/t/amnezia-vpn-api-timeout-errors-1100-1103/79935/1). Updating to 5.0.1.5 didn't help on its own, but applying the fix resolved the issue

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

> Guys, don't laugh on me, but here's the fix:
> 
>     amnezia-vpn = prev.amnezia-vpn.overrideAttrs (oldAttrs: {
>       preConfigure =
>         (oldAttrs.preConfigure or "")
>         + ''
>           export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
>           export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/[\]n$//')"
>         '';
>     });

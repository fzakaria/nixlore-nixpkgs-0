From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Tue, 28 Oct 2025 20:40:05 +0000
Message-ID: <456211.rc2470978507@nixpkgs.nixlore.dev>
In-Reply-To: <456211.rc2469082581@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev> <456211.rc2469082581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#discussion_r2470978507
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
> @@ -8,6 +8,11 @@
>    nix-update-script,
>    nixosTests,
>  }:
> +let
> +  libcosmicAppHook' = (libcosmicAppHook.__spliced.buildHost or libcosmicAppHook).override {

Yes, it's for cross-compilation.

`.__spliced.buildHost` gets the version of the hook that runs on the build machine (not the target). Build hooks need to execute during compilation, so they must be built for the build platform.

The `or libcosmicAppHook` fallback handles normal (non-cross) compilation where the spliced variant doesn't exist.

EDIT: This code snippet is documented on: https://github.com/NixOS/nixpkgs/blob/4a830cf221d1d5daaa94f06ce0348b3d9088658f/doc/languages-frameworks/cosmic.section.md

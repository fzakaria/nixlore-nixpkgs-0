From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 12:49:06 +0000
Message-ID: <497516.rc2899665962@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899665962
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,92 @@
> [...]
> +    mkOption
> +    types
> +    maintainers
> +    ;
> +in
> +{
> +  options.programs.solaar = {
> +    enable = mkEnableOption ''

I think `mkEnableOption` should just use a string, not a multi-line string. If you look at the implementation e.g. at https://noogle.dev/f/lib/mkEnableOption#implementation, you see that the argument gets used in `mkOption`s description. It's probably possible, but I've never seen this being multi-line sftrings, even long ones like at https://github.com/NixOS/nixpkgs/blob/71caefce12ba78d84fe618cf61644dce01cf3a96/nixos/modules/virtualisation/xen-dom0.nix#L198 are single line.

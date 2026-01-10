From: "mytagssma" <mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Sat, 10 Jan 2026 13:08:35 +0000
Message-ID: <474935.rc2678641693@nixpkgs.nixlore.dev>
In-Reply-To: <474935.rc2650169920@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.rc2650169920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r2678641693
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let
> +  cfg = config.programs.btop;
> +in
> +{
> +  options = {
> +    programs.btop = {
> +      enable = lib.mkEnableOption "a setcap wrapper for btop";

> I think you still need to mention that it applies in some cases and not in others, e.g. enabling this on amd cpu is of no use and `btop-rocm` should be used. You can probably refer to the source code to see exactly which cases are useful.

It's useless then , since it only fixes for intel GPU . Having it under programs is also of no use , these options generally remove that extra step in setting them up.
What do you suggest :
1. Should there be another package for intel only , something like btop-intel.
2. Should this enable all options ( set wrapper + cudaSupport + rcomSupport )  so , it work anyway.
3. Or Maybe there can be a package like btop-full with all options.
4. Smart way that somehow select appropriate package and options for their config.
5. Or just have separate options like programs.btop.{ intel / amd / nvidia }.

??

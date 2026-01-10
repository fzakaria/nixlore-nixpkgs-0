From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Sat, 10 Jan 2026 12:03:08 +0000
Message-ID: <474935.rc2678599364@nixpkgs.nixlore.dev>
In-Reply-To: <474935.rc2650169920@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.rc2650169920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r2678599364
X-GitHub-Login: Aleksanaa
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

I think you still need to mention that it applies in some cases and not in others, e.g. enabling this on amd cpu is of no use and `btop-rocm` should be used. You can probably refer to the source code to see exactly which cases are useful.

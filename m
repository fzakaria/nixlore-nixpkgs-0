From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: Move shell completions to package
Date: Thu, 18 Sep 2025 19:03:12 +0000
Message-ID: <444067.rc2360778599@nixpkgs.nixlore.dev>
In-Reply-To: <444067.patch.09c1e6c123d1@nixpkgs.nixlore.dev>
References: <444067@nixpkgs.nixlore.dev> <444067.patch.09c1e6c123d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444067#discussion_r2360778599
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/skim.nix b/nixos/modules/programs/skim.nix
> @@ -8,38 +8,30 @@ let
> [...]
> +    mkIf
>      ;
>    cfg = config.programs.skim;
>  in
>  {
>    options = {
>      programs.skim = {
> -      fuzzyCompletion = mkEnableOption "fuzzy completion with skim";

You should probably add a `mkRemovedOptionModule` notice to trigger on eval.

See https://github.com/NixOS/nixpkgs/blob/90807be07a580d339d0d919fb5fb488fe4dddf6f/nixos/modules/services/misc/forgejo.nix#L58 for a usage example

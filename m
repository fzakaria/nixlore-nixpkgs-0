From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: Move shell completions to package
Date: Thu, 18 Sep 2025 19:00:23 +0000
Message-ID: <444067.rc2360769125@nixpkgs.nixlore.dev>
In-Reply-To: <444067.patch.09c1e6c123d1@nixpkgs.nixlore.dev>
References: <444067@nixpkgs.nixlore.dev> <444067.patch.09c1e6c123d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444067#discussion_r2360769125
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/skim.nix b/nixos/modules/programs/skim.nix
> @@ -8,38 +8,30 @@ let
> [...]
>      ;
>    cfg = config.programs.skim;
>  in
>  {
>    options = {
>      programs.skim = {
> -      fuzzyCompletion = mkEnableOption "fuzzy completion with skim";
> +      enable = mkEnableOption "Whether to enable the skim fuzzy finder.";

`mkEnableOption` can be a bit unintuitive, it already adds this part of the description

https://github.com/NixOS/nixpkgs/blob/8283aacd75f646355c20670fae175e81fc77a700/lib/options.nix#L191

With this change, the docs would render as "Whether to enable Whether to enable ...."

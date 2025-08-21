From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: disable `allowAliases` in the pinned pkgs instance
Date: Thu, 21 Aug 2025 17:07:03 +0000
Message-ID: <435597.rc2291665553@nixpkgs.nixlore.dev>
In-Reply-To: <435597.rc2291653433@nixpkgs.nixlore.dev>
References: <435597@nixpkgs.nixlore.dev> <435597.rc2291653433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435597#discussion_r2291665553
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -17,7 +17,13 @@ let
> [...]
>        nixpkgs;
>  
> -  pkgs = import nixpkgs' { inherit system; };
> +  pkgs = import nixpkgs' {
> +    inherit system;
> +    # We have a pinned nixpkgs revision, so we can safely disable aliases.
> +    # This ensures we don't inadvertently break the shell for anyone who
> +    # disables aliases globally.

Maybe? The link in code looks terrible. I just got it from the permalink feature in GitHub's WebUI. Maybe `See pkgs/top-level/release-outpaths.nix`?

The core of the message is that disabling aliases is for the protection of Nixpkgs self-integrity rather than for the comfort of contributors. We need to be able to remove aliases and **know** that nothing will break. To that end, the eval process, through the linked code, disables them.

There is also a check [at the end of eval.yml](https://github.com/NixOS/nixpkgs/blob/ce9979ec1cdf56d0d5f159018c3f0cd829af684e/.github/workflows/eval.yml#L399) that uses `nix-env` to guess at alias-enabled errors, but it's super loose.

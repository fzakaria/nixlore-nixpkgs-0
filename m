From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Mon, 27 Oct 2025 19:44:48 +0000
Message-ID: <455637.rc2466881465@nixpkgs.nixlore.dev>
In-Reply-To: <455637.rc2463133971@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev> <455637.rc2463133971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#discussion_r2466881465
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -68,7 +68,11 @@ lib.makeOverridable (
> [...]
>        # GIT_CONFIG_GLOBAL (as a file)
>        gitConfigFile ? config.gitConfigFile,
> -    }:
> +      # Passthrough attributes
> +      passthru ? { },
> +      # Allow other attributes to pass through
> +      ...
> +    }@args:

I had `@args` originally to follow `fetchzip`'s pattern, as it passes extra args through to `fetchurl` via `removeAttrs`, however while I did the same we only explicitly handle `passthru` instead of passing all args to `mkDerivation`. The difference here is that while `fetchzip` passes to another fetcher (`fetchurl`), `fetchgit` is passing directly to `mkDerivation`. I think it is a good idea to remove `@args` here like @ConnorBaker suggests for clarity and since we aren't using it for any logic later down the line. 


> Why adding ellipsis? Functions with ellipsis are prone to misspelled/unsupported argument names.

Regarding the ellipsis you're right it is prone to typo risks and we could remove it and only address what we need with `passthru ? {}`, but keeping it is consistent with `fetchzip` and allows for future flexibility if we later need to pass other attributes like custom `meta` etc.

I will remove `...` since we don't immediately have any use for other attributes within `fetchgit`.

From: "adeci" <adeci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 05:24:16 +0000
Message-ID: <455637.rc2463202142@nixpkgs.nixlore.dev>
In-Reply-To: <455637.rc2463133971@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev> <455637.rc2463133971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#discussion_r2463202142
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

You're right that `@args` isn't used, so any extra arguments beyond the explicitly listed ones (and `passthru`) are dropped. This is intentional since we only need to:
1. Accept extra arguments without error (via `...`)
2. Pass through `passthru` specifically (which we merge)

I also figured it may be best to drop everything not explicitly listed since passing all arbitrary arguments to `mkDerivation` could actually be risky, like setting `builder` or `outputHash`, etc.

Do you think it's best to remove `@args`?

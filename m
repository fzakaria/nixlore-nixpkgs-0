From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 15:17:20 +0000
Message-ID: <455637.rc2463873815@nixpkgs.nixlore.dev>
In-Reply-To: <455637.rc2463133971@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev> <455637.rc2463133971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#discussion_r2463873815
X-GitHub-Login: ConnorBaker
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

I think removing `args` would make the intention to drop other arguments clearer.
Since binding the arguments to a variable allows you to access the arguments which weren’t declared (since you’re using no `…`), I assumed that you were going to use `args` in some way (conditional logic, filtering it and passing it on, etc.).

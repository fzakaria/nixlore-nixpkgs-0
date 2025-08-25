From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: upgrade nix version for 1.8.2
Date: Mon, 25 Aug 2025 18:04:08 +0000
Message-ID: <436780.rc2298760173@nixpkgs.nixlore.dev>
In-Reply-To: <436780.rc2298572286@nixpkgs.nixlore.dev>
References: <436780@nixpkgs.nixlore.dev> <436780.rc2298572286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436780#discussion_r2298760173
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -19,8 +19,8 @@ let
> [...]
>        repo = "nix";
> -      rev = "031c3cf42d2e9391eee373507d8c12e0f9606779";
> -      hash = "sha256-dOi/M6yNeuJlj88exI+7k154z+hAhFcuB8tZktiW7rg=";
> +      rev = "b0972b0eee6726081d10b1199f54de6d2917f861";
> +      hash = "sha256-3+GHIYGg4U9XKUN4rg473frIVNn8YD06bjwxKS1IPrU=";
>      })).overrideAttrs
>        (old: {
>          version = "2.30-devenv";

> Should this version carry an -unstable-YYYY-MM-DD suffix? I think so, since we're fetching a specific rev.

I think we'd prefer to cut a release in that case and:

1. Override the `pname` to denote the fork.
2. Use the release versions for `version` and the `rev`.

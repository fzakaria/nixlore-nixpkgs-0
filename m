From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 19:57:04 +0000
Message-ID: <545903.rc3685831489@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3685831489
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,131 +913,127 @@ stdenv.mkDerivation {
> [...]
>  ### How are update scripts executed?
>  
> -Update scripts are to be invoked by the [automatic package update script](../maintainers/scripts/update.nix).
> +Update scripts can be invoked by:
> +
> +- The [automatic package update script](../maintainers/scripts/update.nix).
> +- `nixpkgs-update` iterating Nixpkgs continuously.
> +- [`nix-update`](https://github.com/Mic92/nix-update) when used with the `--use-update-script` flag.

I am strongly against this diff.

1. The whole `## Automatic package updates` section is the doc of `update.nix` (the `updateScript` runner): what `updateScript` it expects and the "protocol" between `update.nix` and `updateScript`.  Mentioning `nixpkgs-update` and `nix-update` here is off-topic.
1. When used as `updateScript` runner, `nix-update` and `nixpkgs-update` just call `update.nix` in the way described here.  So mentioning them here, as "how are update scripts executed", is not right.
1. Mentioning `nixpkgs-update` and `nix-update` here provides little value but confusion.  Users who want to manually run the updateScript of their package, maybe as a way to test if their newly-written updateScript is correct, can be made confused.
1. The remaining section and the following section about "supported features" only focus on `update.nix`.

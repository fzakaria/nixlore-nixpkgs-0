From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 14:18:25 +0000
Message-ID: <545903.rc3699315940@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685831489@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685831489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699315940
X-GitHub-Login: doronbehar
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

> I am strongly against this diff.

I understand that `nix-update` and `nixpkgs-update` should be considered as external projects, and that maybe we should not focus on them too much, but OTOH I think we should document somewhere in our ecosystem how all of these tools play together with the Nix expression of Nixpkgs. We could simply delete that sentence and change the header to:

```md
### How to Run `updateScript`s?

`nixpkgs-update` and `nix-update` can run packages' `passthru.updateScript`s, but the intended way of running them is via `nix-shell maintainers/scripts/update.nix`.
```

Or something like that. What do you think?

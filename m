From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: Allow installManPage to take a piped input
Date: Tue, 12 Aug 2025 22:04:11 +0000
Message-ID: <428382.rc2271397057@nixpkgs.nixlore.dev>
In-Reply-To: <428382.patch.cf9f47535013@nixpkgs.nixlore.dev>
References: <428382@nixpkgs.nixlore.dev> <428382.patch.cf9f47535013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428382#discussion_r2271397057
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
> @@ -16,35 +16,92 @@
> [...]
> +            if test -z "$name"; then
> +                # Use the path
> +                basename=$(stripHash "$arg") # use stripHash in case it's a nix store path
> +            else
> +                # Use the provided name
> +                basename=$name
> +            fi
>          fi

I think it would be better to do

1. Check `arg` non empty. No else after because early return and logically separate.
2. Check `--name`
   - if set, use
   - else, check whether pipe
      - if pipe, error for required `--name`
      - else `stripHash` logic

I think this is better because:

1. Combines and duplicates the have-`--name` case
2. Puts the (combined) `--name` case first, which I think is good because its simpler

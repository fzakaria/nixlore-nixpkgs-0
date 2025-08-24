From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval.misc: run tasks in parallel
Date: Sun, 24 Aug 2025 10:03:12 +0000
Message-ID: <436171.rc2296597586@nixpkgs.nixlore.dev>
In-Reply-To: <436171.rc2296356126@nixpkgs.nixlore.dev>
References: <436171@nixpkgs.nixlore.dev> <436171.rc2296356126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436171#discussion_r2296597586
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -354,9 +354,10 @@ jobs:
> [...]
> -      - name: Query nixpkgs with aliases enabled to check for basic syntax errors
> +      - name: Run misc eval tasks in parallel
>          run: |
> -          time nix-env -I ./nixpkgs/untrusted -f ./nixpkgs/untrusted -qa '*' --option restrict-eval true --option allow-import-from-derivation false >/dev/null
> +          # Ensure flake outputs on all systems still evaluate
> +          nix flake check --all-systems --no-build './nixpkgs/untrusted?shallow=1' &
> +          # Query nixpkgs with aliases enabled to check for basic syntax errors
> +          nix-env -I ./nixpkgs/untrusted -f ./nixpkgs/untrusted -qa '*' --option restrict-eval true --option allow-import-from-derivation false >/dev/null &

Yeah, `time` didn't make much sense for me here - GitHub will already do the logging for us.

I don't think it would be problematic though.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval.misc: run tasks in parallel
Date: Sat, 23 Aug 2025 22:43:12 +0000
Message-ID: <436171.rc2296356126@nixpkgs.nixlore.dev>
In-Reply-To: <436171.patch.3d9cb9f3553b@nixpkgs.nixlore.dev>
References: <436171@nixpkgs.nixlore.dev> <436171.patch.3d9cb9f3553b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436171#discussion_r2296356126
X-GitHub-Login: MattSturgeon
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

This was previously run via `time`.

Is that incompatible with `&`? Was it there for any particular reason? (we already know how long a job step takes)

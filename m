From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Mon, 11 Aug 2025 16:08:18 +0000
Message-ID: <427724.rc2267277553@nixpkgs.nixlore.dev>
In-Reply-To: <427724.rc2266987170@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.rc2266987170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2267277553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -22,13 +26,49 @@ defaults:
> [...]
>      strategy:
>        fail-fast: false
>        matrix:
>          system: ${{ fromJSON(inputs.systems) }}
> -    name: ${{ matrix.system }}
> +        version:
> +          - "" # Default Eval triggering rebuild labels and such.
> +          - ${{ fromJSON(needs.versions.outputs.versions || '[]') }} # Only for ci/pinned.json updates.

Yeah, GHA flattens this. This seems to be the only way to concat two lists with GHA syntax. I found this in some actions discussion, but not in the official docs.

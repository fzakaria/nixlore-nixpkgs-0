From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Mon, 11 Aug 2025 16:09:07 +0000
Message-ID: <427724.rc2267281365@nixpkgs.nixlore.dev>
In-Reply-To: <427724.rc2266979595@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.rc2266979595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2267281365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -22,13 +26,49 @@ defaults:
> [...]
> +        id: versions
> +        run: |
> +          echo "versions=$(trusted/ci/supportedVersions.nix --arg pinnedJson untrusted/ci/pinned.json)" >> "$GITHUB_OUTPUT"
> +
>    eval:
>      runs-on: ubuntu-24.04-arm
> +    needs: versions
> +    if: always()

Right, the latter might make more sense.

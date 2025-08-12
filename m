From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Tue, 12 Aug 2025 08:54:53 +0000
Message-ID: <427724.rc2269172351@nixpkgs.nixlore.dev>
In-Reply-To: <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev> <427724.patch.b523f257ac01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#discussion_r2269172351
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
> +    if: ${{ !cancelled() }}

Not sure what I did here. It seems to actually work, though, which is confusing.

I want the `eval` job to run when:
- The `versions` job succeeds
- The `versions` job is not run at all

I don't want `eval` to run when:
- The `versions` job runs, but fails

`!cancelled()` seems like the wrong condition. I think I need `!cancelled() && !failure()`?

That's assuming "cancelled" is something different from "skipped" (was that the right term, if the `if` condition does not apply, @MattSturgeon?)

---

As for the currently broken `compare` job - I think these conditions propagate, thus I need the same on `compare`.

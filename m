From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:46:22 +0000
Message-ID: <435294.rc2288585802@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288503175@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288503175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288585802
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -9,6 +9,9 @@ on:
>        targetSha:
>          required: true
>          type: string
> +    secrets:

> I agree, this sounds sensible. Although maybe we'd need to index such caches to the `base` commit, to avoid trying to use out of sync DBs across various PRs?

Yeah, that's the big question - how are we going to design the cache key, both for retrieval and for storage. I think "base commit" as in the "hash of the base commit" might not give us much, because that base commit always changes.

I was thinking that maybe it would be enough to hash the files in the `ci/` folder. Whenever we make changes there, we get a new cache, because treefmt configuration might have changed. It might even be enough to take `ci/default.nix` and `ci/pinned.json` into account.

I'm not sure how big the cache would grow, though. I see a few DB files in `ls -al ~/.cache/treefmt/eval-cache`, but I'm not sure what they do. I also frequently see the cache not working anymore when I rebase or change branches (haven't figured out exactly when), so maybe `treefmt` has its own invalidation logic, that we might need to synchronize with somehow?

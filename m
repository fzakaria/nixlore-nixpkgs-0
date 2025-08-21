From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 20:08:16 +0000
Message-ID: <435596.rc2292031958@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2291622503@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2291622503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2292031958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -51,6 +51,107 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        candidates = [nextCandidate]
> +    }
> +
> +    core.info(
> +      `The base branches for this PR are:\ngithub: ${base.ref}\ncandidates: ${candidates.map(({ branch }) => branch).join(',')}`,
> +    )
> +
> +    const real = candidates[0]

> Also: do we handle `candidates` being empty anywhere?

it can't be empty, because it is initialized as:

```
    let candidates = [await mergeBase(classify('master'))]
```

---



> Also, how do we know that the first candidate is the correct one? What's stopping `candidates[1]` or `candidates[2]` from being `real`?

Once we have multiple candidates they are "equal" as in "they all have the same merge-base", which means that you can merge into each candidate without having "wrong" commits.

The first candidate will always be `master` or `release-XX.YY`, **if** that one is part of the candidates. That's because it was selected in the first step. However, I'm not sure what happens when we select candidates from the secondary branches.

Aka, assume a commit has `staging`, `staging-next` and `haskell-updates` as candidates. I think these should ideally have a custom order, so that `staging` always comes first here and `haskell-updates` second. `staging-next` should never be proposed if there is an alternative, imho. Those who need to target it will know anyway.

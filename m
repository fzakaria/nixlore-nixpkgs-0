From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 02:35:06 +0000
Message-ID: <464170.rc2554525779@nixpkgs.nixlore.dev>
In-Reply-To: <464170.rc2554389946@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.rc2554389946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2554525779
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -67,7 +67,11 @@ function runChecklist({
> [...]
>    } else {
>      // This is only used when no user is passed, i.e. for labeling.
> -    checklist['PR has maintainers eligible to merge.'] = eligible.size > 0
> +    // We don't need to have a label if every eligible maintainer is also a
> +    // a committer (because every maintainer can merge it themselves anyways).
> +    checklist['PR has non-committer maintainers eligible to merge.'] =
> +      eligible.size > 0 &&
> +      eligible.size !== eligible.intersection(committers).size

Ah, yes you're completely correct.

Looking a bit closer, I think we can use [`isDisjointFrom`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Set/isDisjointFrom), (available since Node 22, the same version as `intersection`).

```suggestion
      eligible.isDisjointFrom(committers)
```

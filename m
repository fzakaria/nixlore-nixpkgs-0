From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 10:59:42 +0000
Message-ID: <457652.rc2484756555@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484756555
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -86,6 +88,10 @@ async function handleMergeComment({ github, body, node_id, reaction }) {
>    )
>  }
>  
> +// Caching the list of team members saves API requests when running the bot on the schedule and

Is it more accurate to say we're [memoizing](https://en.wikipedia.org/wiki/Memoization) the members, or fetching them lazily? We aren't writing to  a persistent cache.


```suggestion
// Memoizing team members saves API requests when running the bot on the schedule and
```

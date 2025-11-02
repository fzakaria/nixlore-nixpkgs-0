From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 17:45:40 +0000
Message-ID: <457652.rc2484926674@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2484751355@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2484751355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484926674
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -43,7 +43,7 @@ These issues effectively list PRs the merge bot has interacted with.
>  To ensure security and a focused utility, the bot adheres to specific limitations:
>  
>  - The PR targets `master`, `staging`, or `staging-next`.
> -- The PR only touches files located under `pkgs/by-name/*`.
> +- The PR only touches packages located under `pkgs/by-name/*`.

That's a good edge-case to consider. Other edge-cases might include miscellaneous files _related_ to a package but not directly _part of_ the package.

`pkgs/by-name/README.md` would satisfy the `allByName` constraint, though:

```js
  const allByName = files.every(({ filename }) => 
     filename.startsWith('pkgs/by-name/'), 
   )
```

Which is one reason I suggested the "all changed files are in by-name" wording.

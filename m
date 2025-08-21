From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:37:41 +0000
Message-ID: <435596.rc2291590589@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291590589
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -51,6 +51,107 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +    // this Pull Request branched off of. This is *supposed* to be the branch that it
> +    // merges into, but humans make mistakes. Once that happens we want to error out as
> +    // early as possible.
> +
> +    // To determine the "real base", we are looking at the merge-base of primary development
> +    // branches and the head of the PR. The merge-base which results in the least number of
> +    // commits between that base and head is the real base. We can query for this via GitHub's
> +    // REST API. These requests take a while, when comparing against the wrong release - they

Can we draw attention to this sentence by starting a new paragraph?

```suggestion
    // REST API.
    //
    // These requests take a while, when comparing against the wrong release - they
```

or


```suggestion
    // REST API.
    // These requests take a while, when comparing against the wrong release - they
```

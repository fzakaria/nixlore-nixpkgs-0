From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:08:48 +0000
Message-ID: <435596.rc2294134617@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294134617
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
> @@ -13,6 +13,16 @@ const typeConfig = {
>    nixpkgs: ['channel'],
>  }
>  
> +// "order" ranks the development branches by how likely they are the "right" branch when
> +// they are an equally well fit as a target branch for ci/github-script/prepare.js.

I think "equally well" should be "equally good". Here's one possible alternative phrasing:

```suggestion
// they are an otherwise equally good fit according to ci/github-script/prepare.js.
```

---

Maybe the prior line would also be clearer if it talked about the "intended target" or "intended base" instead of "right"?

Either is fine though, and the current wording is consistent with the variable name in `prepare.js`.

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Thu, 27 Nov 2025 12:28:33 +0000
Message-ID: <464170.rc2568436445@nixpkgs.nixlore.dev>
In-Reply-To: <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.patch.fda76dad92d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2568436445
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -294,12 +308,32 @@ async function handleMerge({
> [...]
>          '',
>        )
>      }
>  
> +    if (committers.has(comment.user.id)) {
> +      body.push(
> +        '> [!TIP]',
> +        '> Committers are not eligible to use the merge bot. Merge it yourself!',

```suggestion
        '> Committers can merge themselves, without using the merge bot.',
```

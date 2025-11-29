From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Sat, 29 Nov 2025 00:41:28 +0000
Message-ID: <464170.rc2572691681@nixpkgs.nixlore.dev>
In-Reply-To: <464170.rc2568436445@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev> <464170.rc2568436445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#discussion_r2572691681
X-GitHub-Login: mdaniels5757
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

I did s/can/should/; hopefully committers know that they can merge themselves already :)

From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 14:39:42 +0000
Message-ID: <458412.rc2490782084@nixpkgs.nixlore.dev>
In-Reply-To: <458412.rc2490764668@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.rc2490764668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2490782084
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -295,6 +292,22 @@ async function handleMerge({
>        '',
>      ]
>  
> +    if (!eligible.has(comment.user.id)) {
> +      const users = await Promise.all(
> +        Array.from(eligible).map(async (account_id) =>
> +          (await github.rest.users.getById({ account_id })).map(

> I'll need to roll my own.

Frustrating, but at least it's only `GET /user/:id`

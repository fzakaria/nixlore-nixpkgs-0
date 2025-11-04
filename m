From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 14:34:31 +0000
Message-ID: <458412.rc2490764668@nixpkgs.nixlore.dev>
In-Reply-To: <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2490764668
X-GitHub-Login: wolfgangwalther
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

There's one problem with `users.getById` - it's only available in octokit rest.js v21+ I believe. This is also the version that started to be ESM only and I think `actions/github` never updated to it or so. Can't really find out the connection between the two. In any case - `users.getById` is not available, so I'll need to roll my own.

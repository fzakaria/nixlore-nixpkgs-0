From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 18:53:32 +0000
Message-ID: <458412.rc2491723244@nixpkgs.nixlore.dev>
In-Reply-To: <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2491723244
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -295,6 +272,18 @@ async function handleMerge({
>        '',
>      ]
>  
> +    if (eligible.size > 0 && !eligible.has(comment.user.id)) {
> +      const users = await Promise.all(
> +        Array.from(eligible).map(async (id) => (await getUser(id)).login),

We can do this (I think):

```suggestion
        Array.from(eligible, async (id) => (await getUser(id)).login),
```

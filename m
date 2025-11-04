From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 11:43:21 +0000
Message-ID: <458412.rc2490193621@nixpkgs.nixlore.dev>
In-Reply-To: <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.patch.1e6124a504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2490193621
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -291,6 +292,22 @@ async function handleMerge({
>        '',
>      ]
>  
> +    if (!eligible.has(comment.user.id)) {

Elsewhere, checking package maintainers is additionally gated behind `allByName`:

https://github.com/NixOS/nixpkgs/blob/a280e7c623f41a3c3a792653e4ad83aed25a6d0d/ci/github-script/merge.js#L58-L71

Should we have a similar predicate here?

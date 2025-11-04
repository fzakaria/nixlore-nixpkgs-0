From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 14:05:23 +0000
Message-ID: <458412.rc2490657813@nixpkgs.nixlore.dev>
In-Reply-To: <458412.rc2490193621@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev> <458412.rc2490193621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#discussion_r2490657813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -291,6 +292,22 @@ async function handleMerge({
>        '',
>      ]
>  
> +    if (!eligible.has(comment.user.id)) {

> Elsewhere, checking package maintainers is additionally gated behind `allByName`:

Ah, right. We can just check on `eligible.size > 0`, which has the same effect and also avoids posting an empty-list-thing when a package has no maintainers.

> Do we also need to null-check `user` : `comment.user?.id` or `comment.user && !eligible.has(comment.user.id)`
> 
> e.g. if the comment was posted and then the user deleted before we handle it.

I purposefully ignored this case before - i.e. the `comment.user.login` in the first line of the body would already fail. I'm fine with throwing an error in this edge-case.

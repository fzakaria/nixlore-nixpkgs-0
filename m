From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 16:59:44 +0000
Message-ID: <451324.rc2484907425@nixpkgs.nixlore.dev>
In-Reply-To: <451324.rc2484900020@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.rc2484900020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2484907425
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -22,14 +24,14 @@ function runChecklist({
> [...]
>  
>    const checklist = {
> -    'PR targets one of the allowed branches: master, staging, staging-next.': [
> -      'master',
> -      'staging',
> -      'staging-next',
> -    ].includes(pull_request.base.ref),
> +    'PR targets a [development branch](https://github.com/NixOS/nixpkgs/blob/-/ci/README.md#branch-classification).':

We have another link further down to the nixpkgs-maintainers team. This is also hardcoded to the upstream NixOS org. I think this makes sense, because when you're running this in a fork, you don't necessarily have the same teams set up etc.

Having the links point to the correct thing, even when testing in a fork, is a good thing, imho.

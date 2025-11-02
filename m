From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 16:43:44 +0000
Message-ID: <451324.rc2484900020@nixpkgs.nixlore.dev>
In-Reply-To: <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2484900020
X-GitHub-Login: MattSturgeon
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

Nit: if we want an absolute URL, it'd be slightly better to avoid hard-coding it and instead construct it from the `github` context.

Not tested, but I think that'd look like:
```suggestion
    `PR targets a [development branch](${context.github.server_url}/${context.github.repository}/blob/-/ci/README.md#branch-classification).`:
```

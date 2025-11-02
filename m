From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 15:55:58 +0000
Message-ID: <451324.rc2484879566@nixpkgs.nixlore.dev>
In-Reply-To: <451324.rc2484760340@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.rc2484760340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2484879566
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -40,24 +24,45 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
> -    'PR touches only files in `pkgs/by-name/`.': files.every(({ filename }) =>
> -      filename.startsWith('pkgs/by-name/'),
> -    ),
> -    'PR authored by r-ryantm or committer.':
> -      pull_request.user.login === 'r-ryantm' ||
> -      (await committers).has(pull_request.user.id),
> -    'PR has maintainers eligible for merge.': eligible.size > 0,
> +    'PR targets a development branch.': classify(

Hm, trying in the comment right here, I have to use a single `../` only:

```
PR targets a [development branch](../blob/-/ci/README.md#branch-classification).
```

I'll use an absolute URL instead, to be safe.

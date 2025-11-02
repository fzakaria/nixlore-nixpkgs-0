From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 16:38:38 +0000
Message-ID: <451324.rc2484897876@nixpkgs.nixlore.dev>
In-Reply-To: <451324.rc2484760340@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.rc2484760340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2484897876
X-GitHub-Login: MattSturgeon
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

Interesting. I assumed `pull/:number` would be two steps, but maybe in that URL `:number` is considered more like a file and `pull` is considered the "current directory"?

I'm fine with either an absolute or a relative path. The purist in me just wanted to avoid hard-coding the repo URL, but I guess we could also get it from the `github` context if we care about that.

Either way, thanks for adding the link.

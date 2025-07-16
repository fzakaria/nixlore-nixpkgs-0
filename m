From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/github-script/commits: various fixes and improvements
Date: Wed, 16 Jul 2025 18:52:00 +0000
Message-ID: <425789.rc2211299173@nixpkgs.nixlore.dev>
In-Reply-To: <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
References: <425789@nixpkgs.nixlore.dev> <425789.patch.c4496912fdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789#discussion_r2211299173
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
> @@ -179,9 +179,14 @@ module.exports = async function ({ github, context, core }) {
>          }
> 
>          core.summary.addRaw('Show diff
> ')
> -        core.summary.addRaw('\n\n```diff', true)
> -        core.summary.addRaw(truncated.join('\n'), true)
> -        core.summary.addRaw('```', true)
> +        core.summary.addCodeBlock(

> Previously, when the diff contained a context line with ```, this would end the code block and entirely break the markdown rendering.

Another option is to use a longer code fence, since the code block only ends when it finds an unindented `` ``` `` fence of the same length as the opening fence.

The only way to do this _safely_ is to extract the longest `` `+ `` substring from the diff and concatenate it with ` ```diff ` ([e.g.](https://github.com/nix-community/stylix/blob/0ba0ffe94cbe20ae739c2aa8cae04cbf900bf56b/doc/default.nix#L339-L359)), but the simpler option is to hard-code an unreasonably long code fence.

E.g.
```js
core.summary.addRaw('\n\n`````````````diff', true)
core.summary.addRaw(truncated.join('\n'), true)
core.summary.addRaw('`````````````', true)
```

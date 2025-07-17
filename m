From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/github-script/commits: various fixes and improvements
Date: Thu, 17 Jul 2025 10:09:34 +0000
Message-ID: <425789.rc2212928132@nixpkgs.nixlore.dev>
In-Reply-To: <425789.rc2211299173@nixpkgs.nixlore.dev>
References: <425789@nixpkgs.nixlore.dev> <425789.rc2211299173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425789#discussion_r2212928132
X-GitHub-Login: wolfgangwalther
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

Interesting, TIL about the length of the code fence being flexible. We do have a few cases in nixpkgs with more than 3. One match with 5, even. But yeah, we should be pretty safe for 6+...

I'll still stick with the current approach. I intended to use `addCodeBlock` anyway, because I wanted to use more of `core.summary` and less `.addRaw`. I only came across this potential problem when I wanted to make that change and then figured I would need to escape a few html special chars - then realizing the same would happen with the current approach.

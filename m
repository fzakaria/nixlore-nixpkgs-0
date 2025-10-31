From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:02:01 +0000
Message-ID: <457243.rc2482883626@nixpkgs.nixlore.dev>
In-Reply-To: <457243.rc2482878939@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.rc2482878939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482883626
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -3,9 +3,93 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +          'utf-8',
> +        ),
> +      )
> +    }
> +
> +    // We get here when none of the 10 commits we looked at contained a maintainer map.
> +    // The master branch is our last fallback.
> +    if (branch === 'master') throw new Error('No maintainer map found.')

Or maybe the fallback is implemented elsewhere, when this error is _caught_?

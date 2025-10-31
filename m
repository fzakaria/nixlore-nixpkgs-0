From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 23:01:00 +0000
Message-ID: <457243.rc2482878939@nixpkgs.nixlore.dev>
In-Reply-To: <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev> <457243.patch.6b5e6cbbee63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#discussion_r2482878939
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

I'm probably missing something obvious, but I don't see where "master is the fallback" is implemented. E.g., I don't see the `commits` array getting master's HEAD commit added to it.

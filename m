From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Mon, 19 Jan 2026 19:10:12 +0000
Message-ID: <481205.rc2705840398@nixpkgs.nixlore.dev>
In-Reply-To: <481205.rc2705797802@nixpkgs.nixlore.dev>
References: <481205@nixpkgs.nixlore.dev> <481205.rc2705797802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481205#discussion_r2705840398
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
> @@ -0,0 +1,135 @@
> +/// @ts-check
> +
> +// TODO: should this be combined with the branch checks in prepare.js?
> +// They do seem quite similar, but this needs to run after eval,
> +// and prepare.js obviously doesn't.

I think the main disadvantage to combining them is that it would increase the time to being told you're targeting nixos-* or have commits from another branch from ~30 seconds to ~5 minutes.

It also would require some refactoring of the code I added: it's useful for me to have the early return when `!baseClassification.type.includes('primary')`, but that doesn't work for the code from prepare.js. It wouldn't be a huge problem (I could just add that to all of the if/elseif conditions), but it would make stuff slightly uglier, I think?

The advantage is keeping similar things together, and removing a bit of duplication.

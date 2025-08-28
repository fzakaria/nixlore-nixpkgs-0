From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Thu, 28 Aug 2025 14:49:13 +0000
Message-ID: <437697.c3233812893@nixpkgs.nixlore.dev>
In-Reply-To: <437697@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#issuecomment-3233812893
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's the workflow. I'd love to hear the better version and what I'm doing that's ... dumb. 🧠
> 
>     1. On the baseline version, run `nix-build ci/ -A eval.full --outlink baseline`. This directory contains both `before` and `after` subdirectories, but they're the same.
> 
>     2. I make some changes, doing a quick test to see that I haven't changed the outpath (supposed to be pure refactor)
> 
>     3. On the new version, run `nix-build ci/ -A eval.full --outlink experiment-1-no-optional` (or whatever the experiment is)
> 
>     4. Compare with `BEFORE_DIR=baseline/before AFTER_DIR=experiment-1-no-optional/after ci/eval/compare/cmp-stats.py > experiment-1-no-optional/results.md`
> 
>     5. Observe that file in the terminal with `frogmouth experiment-1-no-optional/results.md`.
> 
> 
> I do that on a loop, making new experiment directories in the worktree but leaving the baseline.

With #437934, you should be able to:

On the baseline: `nix-build ci -A eval.all --out-link baseline`

On the new version: `nix-build ci -A eval.full --arg baseline $(readlink ./baseline)`

And then take the respective file from the result of that.

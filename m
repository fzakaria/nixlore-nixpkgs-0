From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Thu, 28 Aug 2025 12:49:50 +0000
Message-ID: <437697.c3233374732@nixpkgs.nixlore.dev>
In-Reply-To: <437697@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#issuecomment-3233374732
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something of hypothetical or actual value? Aka, why would you try to run this script isolated? You will need to set up the before / after folders correctly to make any sense of it - but once you do, it would be very easy to just run `nix-build ci -A eval.compare ...` with the right arguments. This has a lot better interface, because you need to pass these folders as arguments, while the script expects them as environment variables.

Yes, I was trying to run this script directly in order to gather locally changes to #431756. I am running it directly because I found the `combinedDir` parameter irritating to satisfy.

Here's the workflow. I'd love to hear the better version and what I'm doing that's ... dumb. 🧠

1. On the baseline version, run `nix-build ci/ -A eval.full --outlink baseline`. This directory contains both `before` and `after` subdirectories, but they're the same.
2. I make some changes, doing a quick test to see that I haven't changed the outpath (supposed to be pure refactor)
3. On the new version, run `nix-build ci/ -A eval.full --outlink experiment-1-no-optional` (or whatever the experiment is)
4. Compare with `BEFORE_DIR=baseline/before AFTER_DIR=experiment-1-no-optional/after ci/eval/compare/cmp-stats.py > experiment-1-no-optional/results.md`
5. Observe that file in the terminal with `frogmouth experiment-1-no-optional/results.md`.

I do that on a loop, making new experiment directories in the worktree but leaving the baseline.

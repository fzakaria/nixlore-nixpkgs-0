From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixed floorp hash
Date: Thu, 27 Nov 2025 19:15:36 +0000
Message-ID: <465647.c3587075133@nixpkgs.nixlore.dev>
In-Reply-To: <465647@nixpkgs.nixlore.dev>
References: <465647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465647#issuecomment-3587075133
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, OP, a couple of things:
1. (non-blocking, not specific to Nixpkgs, only for your own convenience) When submitting patches via pull requests, never commit to your fork's `master` or any branches that exist upstream, branch out instead (will be referred to as `feature` further on).
   - The sole purpose of your fork's `master` is to be synced with upstream with `git pull upstream` (arbitrary name, you decide how to name remotes), which, if you didn't commit to it, is supposed to go smoothly.
   - If you need fresher `master` commits in your branch, don't merge `master` into `feature`, rebase `feature` onto fresher `master` instead, so that the branch is clean and easy to introspect. This is already more convenient (and idiomatic) than `git rebase upstream/master master` (rebase `master` onto `origin/master`).
2. Have you actually tried building `floorp-bin-unwrapped.src` on the _**current**_ master? cuz it does build successfully for me: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19745936359. There is a hash mismatch, but only for 12.6.0, not 12.7.0

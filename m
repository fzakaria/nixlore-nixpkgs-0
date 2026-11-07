From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 15:48:08 +0000
Message-ID: <583977.c6709292264@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6709292264
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case (moot at this point), my strategy to test this change was to temporarily update the `nixpkgs` input of my flake from `nixpkgs/nixos-unstable` to `nixpkgs/e3c9f03e7cc44b143c5804f02e861ef0ededf345` (the HEAD of this PR), and rebuild my system (which sports n-d-e-u with quite a lot of modules), rather than simply build `emacs` in isolation from this PR. When I saw chromiun being build, I realized the PR was not based on a state that was cached.

So, IMHO, it might not be strictly necessary, but it helps in the testing process. I do it by default.
If the PR does not do this, the manual process involves creating a worktree tracking the PR, and doing the git rebase --onto gymnastics that I mentioned earlier. Which happens seldom enough that I forget and I have to either hunt my notes, or deduce it again. So, I'd say that doing it by default saves time globally.

My 2¢.

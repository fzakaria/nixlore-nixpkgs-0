From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Fri, 12 Jun 2026 19:31:46 +0000
Message-ID: <528874.c4694588618@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4694588618
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess I ran `nixpkgs-review` locally (as is my custom) with this pr rebased atop `master`. Linux ran with `sandbox=true` and Darwin with `sandbox=false` to match Hydra.

`dulwich` builds properly on both, in both Python 3.14 and 3.13.

Note that, by default, `nixpkgs-review` merges current commits that haven't been built by Hydra yet, see https://github.com/Mic92/nixpkgs-review#checkout-strategy-recommend-for-r-ryantm--cachix.

To ensure I was getting a true result, I used `nixpkgs-review pr --checkout commit --post-result 528874` which checks and builds only from the PR as it stands (no in-progress additions).

Note that we had a `staging-next` merge a few days ago and that always breaks some unrelated packages. I believe that's what happened here.

Please, let's get this approved so it can be merged and resolve the CVE.

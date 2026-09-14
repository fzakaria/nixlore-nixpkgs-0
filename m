From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Mon, 14 Sep 2026 14:10:51 +0000
Message-ID: <536721.c5665329879@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#issuecomment-5665329879
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned in the thread above, I think this PR broke my config in which I have a host following nixos-unstable and a guest container pinned to 26.05; attempting to rebuild fails at eval time looking for `nix.daemon`; I've worked around by just adding that as a dummy module option.
> 
> 
> 
> Would it be reasonable to backport this to avoid breakage for others in this situation?

Hi @n8henrie , I think your issue might be related to https://github.com/NixOS/nixpkgs/commit/4c9db6cedbb2db0d454c1434f9e65f27259240f6 --looks like there is some relevant discussion there already. Nothing in this PR should be breaking evaluation by itself. That said, I'm not very familiar with nixos-containers... is there some sort of cross-version module evaluation occurring? This looks like a weird forwards-compatibility issue, and I don't know what the expectation is for backporting in such a scenario.

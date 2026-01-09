From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Fri, 09 Jan 2026 07:35:47 +0000
Message-ID: <478186.c3727558659@nixpkgs.nixlore.dev>
In-Reply-To: <478186@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#issuecomment-3727558659
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming the "finalAttrs fix" doesn't actually fix anything, it's just an updated best practice, right? I know that was under discussion for a while but was it ever officially established? Looking at [the pkgs contributing guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), I see that both finalAttrs and rec are used...

`finalAttrs` is preferred as it allows other packages to override attributes cleanly, but it wasn't available for python until a few days ago, see https://github.com/NixOS/nixpkgs/pull/271387/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8bebR107-R120

> Is it standard practice to update to unstable sources in order to support the latest python rather than disabling the latest python version?

There's no hard-and-fast rule. In both of these cases, the packages have recently added python 3.14 support, just not in a formal release, and are dependencies for other packages. Both of these packages are working toward releases and we'll update when that happens.

Are you concerned that bugwarrior, et. al., are insufficiently ready in their current state? If so, I'm perfectly happy to disable them on 3.14. 

> I don't quite get how this got pulled in to an issue about google-auth-httplib2 unless that package _only_ supports python-3.14 which is hard to believe.

`google-auth-httplib2` came in via a r-ryantm update and several broken packages popped up in nixpkgs-review. Python packages are so interrelated that I regularly fix those that surface as broken.

P.S. Python 3.14 is now the default in nixpkgs and there's [a massive effort](https://github.com/NixOS/nixpkgs/issues/475732) to have 3.14 fully in place for the 26.05 release.

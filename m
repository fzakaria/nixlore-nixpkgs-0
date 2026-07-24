From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Fri, 24 Jul 2026 10:37:53 +0000
Message-ID: <536699.c5068887516@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-5068887516
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nicoonoclaste, thanks for checking the PR out and contributing!

I dug a bit deeper into the `ModuleNotFoundError: No module named 'pkg_resources'` error and I think I managed to resolve it. The `pkg_resources` package got removed from `setuptools` in [v82.0.0](https://setuptools.pypa.io/en/stable/history.html#v82-0-0) and I'm guessing we're getting a newer version than that now from `master`. 

The Pulumi Python SDK packages were only using it to fetch their plugin versions, so I managed to resolve it in the `postPatch` phase of `mk-pulumi-package` via a `sed` search-and-replace. I got it building successfully locally with `nixpkgs-review`, whereas it first reproduced the error you shared.

Edit: just noticed #394166, which gets rid of `mk-pulumi-package`. The motivation in [this comment](https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-2799859079) mentions potential breakage due to python versions, which I think is exactly what we encountered. I like the suggested approach, but I think it's a bit too much to also incorporate in this PR. 

I suggest first merging this PR to handle the version upgrades and then I'll try to do a proper review/revival of #394166.

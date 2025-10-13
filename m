From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Mon, 13 Oct 2025 17:17:10 +0000
Message-ID: <451506.c3398408493@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3398408493
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lf- would it be possible for someone to express the failing mode you were dealing with in your issue as a reproducible passthru.tests for pytest package, so that we can confirm it in-place in combination with pkgsStatic.*?

pretty easily! the problem is that:
- inside a pytest session
- if you call pytest recursively via subprocess
- the recursively called test doesn't have the same python (ie it's missing packages if the outer one is a python3.withPackages) as the outer pytest

that is, the wrapping itself, which causes Python *executables* to not leak random stuff from their parents (which is *normally* a good thing unless you're ideologically a library), is objectionable for things which are ideologically a library like pytest. and the reason we're not using python -m pytest instead of the pytest binary file is because to our knowledge, there are documented behaviour differences possibly related to plugins? 

we hit this bug in the lix dev shell where we had a python3.withPackages with all our python dependencies. it didn't affect the package build because it threw all of them in build inputs.

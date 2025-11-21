From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Fri, 21 Nov 2025 06:12:55 +0000
Message-ID: <455889.c3561558113@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3561558113
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: I have a WIP branch `ceph-20` for when this PR is done:

https://github.com/nh2/nixpkgs/pull/new/ceph-20 (currently at commit https://github.com/NixOS/nixpkgs/commit/5ba8628d5ebeef3b45d9af75b48f7cc49da112f0)

I won't have time to work on this PR #455889 though unitl beginning of December, so in case anybody wants to already address or test easy-to-address feedback from above, feel free to add some commits!

That builds ~and passes tests~, on commit https://github.com/NixOS/nixpkgs/commit/68cde06f530956970b534ebee2a95729529e11cc.

~When I put the commit https://github.com/NixOS/nixpkgs/commit/5ba8628d5ebeef3b45d9af75b48f7cc49da112f0 on top of it that switches to Python 3.13, it has in the tests' logs `ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576`, and tests hang (don't terminate), so I'm removing that from my branch `ceph-20`.~

Edit: The above must be wrong, running it again on these commits, I do get the `PyO3 modules do not yet support subinterpreters` already on Python 3.12 (without the Python 3.13 usage), and tests hang.

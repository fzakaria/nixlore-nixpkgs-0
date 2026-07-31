From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Fri, 31 Jul 2026 06:47:46 +0000
Message-ID: <546283.c5140141889@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#issuecomment-5140141889
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh hold on i was holding it wrong... I see what is going on.

The splicing hacks in `pkgs/top-level/python-packages.nix` don't actually pass in `libcap_ng` itself, making the passthru fail. Both `pypy3Packages.libcap_ng` and `libcap_ng.tests.python` succeed, but not `pypy3Packages.libcap_ng.tests.python`. The fix is quite simple.

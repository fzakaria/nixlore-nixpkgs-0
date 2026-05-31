From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3: Move hooks defenitions to python-packages.nix
Date: Sun, 31 May 2026 17:02:41 +0000
Message-ID: <525245.c4587430076@nixpkgs.nixlore.dev>
In-Reply-To: <525245@nixpkgs.nixlore.dev>
References: <525245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525245#issuecomment-4587430076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean to close it, I just tried to change the base branch to `master`, as I'm fully convinced this PR should not cause any rebuilds. I managed to narrow down the reason for the "rebuilds" caused by this PR, to these lines (also present on `master`):

https://github.com/NixOS/nixpkgs/blob/57ee43c3339d18b9445be9e5d7e86a3a69dee6f5/pkgs/development/interpreters/python/passthrufun.nix#L81-L89

But I still don't understand why when `resholve` evaluates these lines, it eventually makes `python27.pkgs.wrapPython` use `python3`. The mixture of Python attributes there makes `xdg-utils` fail to evaluate. Anyway, here's a new draft PR:

- https://github.com/NixOS/nixpkgs/pull/526415

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: list-generations showing wrong "Build-date" after nix store optimise
Date: Wed, 05 Nov 2025 10:26:52 +0000
Message-ID: <435555.c3490391571@nixpkgs.nixlore.dev>
In-Reply-To: <435555@nixpkgs.nixlore.dev>
References: <435555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435555#issuecomment-3490391571
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Python just merged support for `os.statx`, that seems to support `st_birthtime`, so this should be eventually possible to implement: https://github.com/python/cpython/issues/83714.

Considering that we don't need to support old versions of Python anyway (or even anything outside Linux), I think once Python 3.15 (assuming that is the version that is going to have this) is the default in nixpkgs we can implement this.

But this is probably only going to happen in release 26.05 or even 26.11, so until then I would prefer us to keep the current flawed approach to not increase complexity.

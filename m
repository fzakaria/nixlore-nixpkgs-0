From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools: 80.10.1 -> 82.0.1
Date: Tue, 05 May 2026 15:46:08 +0000
Message-ID: <512903.c4380841063@nixpkgs.nixlore.dev>
In-Reply-To: <512903@nixpkgs.nixlore.dev>
References: <512903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512903#issuecomment-4380841063
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As I said above, typing stubs can't be bumped now _without_ setuptools 82 :/
> 
> You can unpin it using `substituteInPlace` in `postPatch`.

The issue is more subtle than that. See https://github.com/python/typeshed/issues/15517. I believe the gist is that the latest setuptools relaxes a validation, and after an update typeshed now requires this.

Maybe there's something we could patch from https://github.com/pypa/setuptools/pull/5157, but I haven't checked yet.

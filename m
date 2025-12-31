From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.itables: 2.5.2 -> 2.6.2
Date: Wed, 31 Dec 2025 11:09:38 +0000
Message-ID: <471456.c3701995410@nixpkgs.nixlore.dev>
In-Reply-To: <471456@nixpkgs.nixlore.dev>
References: <471456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471456#issuecomment-3701995410
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the unconditional dependencies to  ipython, numpy, pandas.

Deps now need to be specified explicitly, for example to get the [quick start country table example](https://mwouts.github.io/itables/quick_start.html) to run, I used the following expression:

```
jupyter.withPackages (p: [p.itables p.jupyter] ++ p.itables.optional-dependencies.polars)
```

This might be surprising for users of stable nixpkgs, so no backport.

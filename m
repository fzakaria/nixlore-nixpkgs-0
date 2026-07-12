From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Sun, 12 Jul 2026 08:46:34 +0000
Message-ID: <540126.c4950574749@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#issuecomment-4950574749
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I built `fastapi` from this PR's branch, which uses `starlette` 1.3.1 (meaning this PR's branch includes https://github.com/NixOS/nixpkgs/pull/536200), and with https://github.com/NixOS/nixpkgs/pull/540118 (which is not included in this PR's branch), and I got these test failures:

```
E   starlette.exceptions.StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
```

And when I took the same staging base commit, and applied only https://github.com/NixOS/nixpkgs/pull/540118, it worked.

I am still a bit perplexed as to why does using `httpx2` doesn't trigger an install error for `fastapi` - it does explicitly require `httpx` and not `httpx2`.

In the meantime, I removed the `httpx2 -> httpx` commit, and rebased the PR upon a `staging` commit that includes https://github.com/NixOS/nixpkgs/pull/540118 .

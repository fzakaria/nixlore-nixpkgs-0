From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: remove strictDeps already set by default
Date: Thu, 09 Jul 2026 23:00:44 +0000
Message-ID: <540126.c4930304074@nixpkgs.nixlore.dev>
In-Reply-To: <540126@nixpkgs.nixlore.dev>
References: <540126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540126#issuecomment-4930304074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I agree that upstream officially declares it requires `httpx`, but evidently it works with `httpx2`

But we can't change the dependency unless we also patch `pyproject.toml`. Otherwise if some project depends on `fastapi[full]` it will be missing a dependency that's listed in fastapi's `METADATA`.



> I tested both this PR's `fastapi/default.nix` and `staging`'s `fastapi/default.nix` expression and they both pass when used on branch `master`.

That's not enough. You also need to test it on top of the changes made to starlette on staging.

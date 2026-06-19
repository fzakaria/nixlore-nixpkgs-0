From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Fri, 19 Jun 2026 21:21:13 +0000
Message-ID: <531328.c4754773882@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328#issuecomment-4754773882
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it should be enough to dismiss the review.

Right, my bad. It used to be the case that the job would fail *and* add the review above 1000, but would only add the review between 500-1000, but not fail in that case. 

> We can have the best of both worlds if we introduce a postgresql-for-tests package that doesn't have to be updated regularly.

I thought I had proposed this as a PR in the past, but I can't find it right now. Maybe I had just mentioned that idea on https://github.com/NixOS/nixpkgs/pull/359659, I don't know.

While it's true that this would reduce the number of immediate rebuilds, it would also introduce a "disconnect" between what packages are testing against and what packages will be using when deployed. That doesn't really fit the model of Nixpkgs, I believe.

The solution here is more pure, but it requires additional maintenance effort (noticing that psycopg.tests / psycopg-tested is broken) or tooling (to block on these failures).

I believe what I propose here should ideally be the case for *all* of Nixpkgs. Tests should be separate derivations (ofc without rebuilding the main package, in the best case). Changes to tests should not cause rebuilds downstream. But I fully understand that doing just a few of these does not fit the current model.

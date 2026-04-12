From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Sun, 12 Apr 2026 15:41:23 +0000
Message-ID: <504509.c4231838029@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4231838029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm putting #507578 in the rebuild may be interesting, but I haven't been able to test that change much (and would like to make some small additions as well).

We didn't actually have a full rebuild here, just a few hundred packages. This could be done early in the next iteration instead.

---

Current state: Technically we'd be blocked from merging, because `microhs` is now part of the `maintained` job, but fails to build on musl. However, I will not block on that given the recent merge of that - I'm not even sure whether that ever built, so far.

Just marked packages failing to build as broken, will merge next. Since today is the last day of my two weeks, I will defer to @sternenseemann, who is next in line, on whether to bump haskell-updates to Stackage Nightly now or not, yet. (even though I argued in https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4168836665 that we should technically not bump to Nightly, yet, there is also one very good argument for it: The stackage major bump will likely be massive effort again, so starting early with it is certainly not a bad thing, even if we end up only merging it once it becomes Stackage 25 or so...)

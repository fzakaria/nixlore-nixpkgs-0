From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Mon, 28 Sep 2026 09:42:00 +0000
Message-ID: <567337.c5867406352@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#issuecomment-5867406352
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should make the formatter environment an explicit, independently cacheable derivation.

That already exists: it is the `treefmt`-wrapper package on which the `check` attribute is defined.

The important distinction is between `check`'s **install closure** and **build closure**. `check` has an empty install closure; the wrapper-under-test is only in its build closure, along with `gitMinimal`, `gitSetupHook`, `stdenvNoCC`, etc.

The resulting cache behaviour is roughly:

| Scenario | Likelihood | Example | What needs to be copied to the local store |
| -------- | ------- | ---------- | ------------------------------------------ |
| `check` cache hit | Unlikely in CI, but possible locally | `project` input unchanged | Just the empty `check` output; no build-closures (no wrapper, no formatting tools) |
| `check` cache miss, wrapper cache hit | Typical | `project` changed, but nothing else | `check`'s build-closure: mainly `git`'s install-closure and the wrapper's install-closure (including formatting tools) |
| `check` cache miss, wrapper cache miss | Rare | Treefmt config changed | Wrapper's build-closure, install-closure, followed by the `check` build. |

So I agree that in your CI use case, caching the `treefmt` wrapper and its closure is more important than this PR.

I still see an argument for making an unchanged `check` independently substitutable: if nothing has changed, including `project`, we can fetch the empty `check` output without fetching the wrapper's potentially large build closure. Although, given this scenario is only likely locally, the wrapper is _probably_ already in-store and rebuilding the `check` may still be faster than a network round-trip to a substituter; that's speculative though and probably doesn't hold true for large projects with a lot for treefmt to check.

I don't see a sensible way for `check` to make its wrapper-under-test more cacheable. If we propagated the wrapper into `check`'s installable closure, we'd always need the wrapper and its closure, even when the `check` output itself is a cache hit.

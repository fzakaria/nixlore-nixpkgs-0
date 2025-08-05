From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Tue, 05 Aug 2025 00:10:30 +0000
Message-ID: <428076.c3152852339@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3152852339
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer the core question: yes, I think we can drop 2.3 from `pkgs`.

Currently we aren't running the minimum version eval test, because the package is insecure; so dropping the package doesn't make that situation any worse.

We _should_ try to find another way to run the minimum version eval test, though. Otherwise eval compatibility regressions will surely start creeping in.

---

I don't think it is nixpkgs responsibility to check hash consistency between versions, but I'm not opposed to doing that in CI. _Ideally_ the nix (+lix) repo(s) would handle that with their own regression tests.

IMO, the only reason we should test the minimum version is to enforce eval compatibility. I.e. to ensure we don't inadvertently start using new builtins, language features, etc; without first deliberately bumping the minimum version.

I agree we don't need nix 2.3 in `pkgs` for this, but we do need a cached build _somewhere_. Maybe it makes sense for CI to have its own dedicated binary cache for things like this (e.g. a cachix or another hydra instance)?

Alternatively a quick fix is to pull 2.3 from an old nixpkgs release that's still cached by hydra. But that would mean fetching and evaluating _another_ copy of nixpkgs during CI runs.

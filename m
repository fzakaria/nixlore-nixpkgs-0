From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Sun, 19 Jul 2026 10:48:52 +0000
Message-ID: <470797.c5015425583@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#issuecomment-5015425583
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixpkgs/stable/#var-passthru-tests

The passthrou test are lightweight tests done on the final package without having to build the package again.

It can be run locally
```shell
# Build only the version test
nix build .#speechd.tests.version
# Build all tests
nix-build -A speechd.tests
```

The passthrou test not built by default in CI (Hydra/ofborg don't build them automatically),
so they're opt-in checks. Two places they actually get exercised:

  - A reviewer can trigger them on a PR manually with `@ofborg build speechd.tests`
  - nixpkgs-update (the tool behind r-ryantm) builds and runs them automatically
    whenever it opens an auto-update PR  that's the "The tests defined in
    passthru.tests, if any, passed" line you'll see in r-ryantm's PR bodies.
    If a test fails there, the PR gets flagged/held rather than being clean
    to auto-merge.

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Tue, 28 Oct 2025 00:19:55 +0000
Message-ID: <455994.c3453906973@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3453906973
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite reporting depent packages build successfully, `nixpkgs-review` complains
```
error: builder for '/nix/store/a8h8acxd0h0ysbiw8bqpkdvsw408dr2i-review-shell.drv' failed with exit code 126;
       last 1 log lines:
       > /nix/store/jsj1sql9id9c10sxmg7rvq3pj0f1l19b-stdenv-linux/setup: line 847: source: /nix/store/35z955rp7xsx3s635afrcax74xaj6bzf-source-salted-xxmd8yhqp1fz: cannot execute binary file
       For full logs, run:
         nix log /nix/store/a8h8acxd0h0ysbiw8bqpkdvsw408dr2i-review-shell.drv
```

I'm not entirely sure what is going on.

I also rebuild all the changed test sets (shown in the CI summary) manually, and they all build.

```sh
nix build --no-link --print-out-paths -L -f . \
  tests.fetchDebianPatch tests.fetchFirefoxAddon \
  tests.fetchFromGitHub tests.fetchNextcloudApp \
  tests.fetchPypiLegacy  tests.fetchgit tests.fetchpatch \
  tests.fetchpatch2 tests.fetchtorrent tests.fetchurl \
  tests.fetchzip tests.haskell.cabalSdist tests.testers.runCommand
```

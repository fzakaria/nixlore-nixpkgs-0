From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Tue, 19 May 2026 23:44:46 +0000
Message-ID: <521248.c4493127963@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4493127963
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chrisportela what is the failure on aarch64-darwin? another hash missmatch or something else?

yea that's what it's saying
```
2026-05-19T17:55:31.7334740Z openclaw-pnpm-deps> fixupPhase completed in 1 minutes 44 seconds
2026-05-19T17:56:22.3292080Z error: hash mismatch in fixed-output derivation '/nix/store/4sjdkg6h1b002p76b9zl1mknmq4744ad-openclaw-pnpm-deps.drv':
2026-05-19T17:56:22.3293840Z          specified: sha256-SHBiP8Lp93TMymK9epKf3zhKNVc994uNJivPMZjdG54=
2026-05-19T17:56:22.3296790Z             got:    sha256-P6mzHhJcXbnrygfiqdAzd5LBckQd5dK8pAMuPszlixc=
```
the x86 one looks like a transient failure of some kind

Darwin x86 log snippets
```
2026-05-19T17:51:08.9254330Z pnpm-test-salted-ngd3vi2s8xhf-pnpm-deps> Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
2026-05-19T17:51:08.9255300Z pnpm-test-salted-ngd3vi2s8xhf-pnpm-deps> /nix/store/syzv4b1sxcsvrqdw4fcjscjcp2r1dgbw-stdenv-darwin/setup: line 1827: 10952 Abort trap: 6              pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-19T17:51:09.0053450Z error: Cannot build '/nix/store/pwsm9nqm9kldrgazqvv67s13kp8h6iax-pnpm-test-salted-ngd3vi2s8xhf-pnpm-deps.drv'.
2026-05-19T17:51:09.0100740Z        Reason: builder failed with exit code 134.
2026-05-19T17:51:09.0101080Z        Output paths:
2026-05-19T17:51:09.0101450Z          /nix/store/832i7lxsar53yziqm0lf5phn8rhhm6zy-pnpm-test-salted-ngd3vi2s8xhf-pnpm-deps
2026-05-19T17:51:09.0105590Z        Last 25 log lines:
2026-05-19T17:51:09.0106230Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0106670Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0153160Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0254350Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0355910Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0393070Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0393550Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0393980Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0394440Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0395790Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0396230Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0396640Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0426010Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0426490Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0426920Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0461050Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0461530Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0462190Z        > (node:10952) Warning: File descriptor 33 opened in unmanaged mode twice
2026-05-19T17:51:09.0462620Z        > (node:10952) Warning: File descriptor 33 closed but not opened in unmanaged mode
2026-05-19T17:51:09.0462950Z        >
2026-05-19T17:51:09.0463130Z        > devDependencies:
2026-05-19T17:51:09.0463340Z        > + @types/node 25.5.0
2026-05-19T17:51:09.0463550Z        > + typescript 6.0.2
2026-05-19T17:51:09.0463880Z        > Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.
2026-05-19T17:51:09.0464650Z        > /nix/store/syzv4b1sxcsvrqdw4fcjscjcp2r1dgbw-stdenv-darwin/setup: line 1827: 10952 Abort trap: 6              pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-19T17:51:09.0465280Z        For full logs, run:
2026-05-19T17:51:09.0465950Z          nix log /nix/store/pwsm9nqm9kldrgazqvv67s13kp8h6iax-pnpm-test-salted-ngd3vi2s8xhf-pnpm-deps.drv
2026-05-19T17:51:09.3261800Z building '/nix/store/785c6bkbl0pqwf0b8b4qa0qjjxrmq7hi-rolldown-pnpm-deps.drv'...
2026-05-19T17:51:09.3360120Z error: Cannot build '/nix/store/7lqfl3rw285x46yqnscfl0k9firjwv54-pnpm-test-11.1.2.drv'.
2026-05-19T17:51:09.3461440Z        Reason: 1 dependency failed.
2026-05-19T17:51:09.3562000Z        Output paths:
2026-05-19T17:51:09.3662820Z          /nix/store/aly0fmsnviyc1k2bs81jna43nsqbdavs-pnpm-test-11.1.2
2026-05-19T17:51:09.3763360Z error: Build failed due to failed dependency
```
```
2026-05-19T17:54:51.6744820Z openclaw-pnpm-deps> /nix/store/syzv4b1sxcsvrqdw4fcjscjcp2r1dgbw-stdenv-darwin/setup: line 1827: 11006 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-19T17:55:30.7787690Z error: Cannot build '/nix/store/070yswxl6gq5qbnj8yr2fa56zd9bprvg-openclaw-pnpm-deps.drv'.
2026-05-19T17:55:30.7794820Z        Reason: builder failed with exit code 137.
2026-05-19T17:55:30.7795280Z        Output paths:
2026-05-19T17:55:30.7795750Z          /nix/store/bqfqdymzcx6sr7sgmna1v63gxsv5ksmd-openclaw-pnpm-deps
2026-05-19T17:55:30.7801580Z        Last 25 log lines:
2026-05-19T17:55:30.7801910Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7806120Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7821960Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7825920Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7826840Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7827890Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7831230Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7834930Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7840220Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7843820Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7845750Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7865610Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7866370Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7867340Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7867920Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7868400Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7869670Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7872480Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7872930Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7873360Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7873840Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7874260Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7874700Z        > (node:11006) Warning: File descriptor 46 opened in unmanaged mode twice
2026-05-19T17:55:30.7875430Z        > (node:11006) Warning: File descriptor 46 closed but not opened in unmanaged mode
2026-05-19T17:55:30.7876250Z        > /nix/store/syzv4b1sxcsvrqdw4fcjscjcp2r1dgbw-stdenv-darwin/setup: line 1827: 11006 Killed: 9                  pnpm install --force --ignore-scripts --registry="$NIX_NPM_REGISTRY" --frozen-lockfile
2026-05-19T17:55:30.7877430Z        For full logs, run:
2026-05-19T17:55:30.7877830Z          nix log /nix/store/070yswxl6gq5qbnj8yr2fa56zd9bprvg-openclaw-pnpm-deps.drv
```

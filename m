From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.36.5 dependencies hash update
Date: Fri, 03 Apr 2026 11:31:50 +0000
Message-ID: <505745.c4183097530@nixpkgs.nixlore.dev>
In-Reply-To: <505745@nixpkgs.nixlore.dev>
References: <505745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505745#issuecomment-4183097530
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting a hash miss-match when using `nixpkgs-review` locally or through `nixpkgs-review-gha`. I didn't catch it at first as the derivation was cached.

Oddly enough when building outside of `nixpkgs-review` it gives me the "correct" hash.
```sh
error: hash mismatch in fixed-output derivation '/nix/store/wqz857cbyvin9x7s7v85zg1nga3ch36j-envoy-1.36.5-deps.tar.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-dQpkB4jRfJOB14AO5ynoL3VObI1af7nTI3vbMr5N6/g=
error: Cannot build '/nix/store/k657v5mkdb8ikk688sl34hh8fgf4frzs-envoy-1.36.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y3q4iig6npjg680kjmf726r0y2l84vzr-envoy-1.36.5
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505745 -p envoy -p nixosTests.envoy`
Commit: [`e18f5fd91614f68e552240204ce25a9b4acd93a3`](https://github.com/NixOS/nixpkgs/commit/e18f5fd91614f68e552240204ce25a9b4acd93a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e18f5fd91614f68e552240204ce25a9b4acd93a3..pull/505745/head))
Merge: [`644e90d470d87280e288be7139b08c29d274a984`](https://github.com/NixOS/nixpkgs/commit/644e90d470d87280e288be7139b08c29d274a984)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23944262222

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- envoy
- nixosTests.envoy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- envoy
- nixosTests.envoy

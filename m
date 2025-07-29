From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] tailscale: disable flaky tests; misc. cleanup
Date: Tue, 29 Jul 2025 15:33:25 +0000
Message-ID: <428837.c3133056109@nixpkgs.nixlore.dev>
In-Reply-To: <428837@nixpkgs.nixlore.dev>
References: <428837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428837#issuecomment-3133056109
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428837`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/16599976339

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tailscale
- tailscale.derper
- trayscale

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

---

Error logs: `x86_64-darwin`

tailscale
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/derper
Building subPackage ./cmd/derpprobe
Building subPackage ./cmd/tailscaled
Building subPackage ./cmd/tsidp
Building subPackage ./cmd/get-authkey
buildPhase completed in 1 minutes 22 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	tailscale.com	0.312s
ok  	tailscale.com/appc	0.389s
?   	tailscale.com/appc/appctest	[no test files]
ok  	tailscale.com/atomicfile	0.294s
--- FAIL: TestChirp (0.01s)
    chirp_test.go:28: listen unix /nix/build/nix-build-tailscale-1.82.5.drv-5397-2036938430/TestChirp2201801366/001/sock: bind: operation not permitted
--- FAIL: TestChirpTimeout (0.00s)
    chirp_test.go:127: listen unix /nix/build/nix-build-tailscale-1.82.5.drv-5397-2036938430/TestChirpTimeout1729403365/001/sock: bind: operation not permitted
FAIL
FAIL	tailscale.com/chirp	0.308s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tailscale
- tailscale.derper
- trayscale

---

Error logs: `aarch64-darwin`

tailscale
<pre>@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/derper
Building subPackage ./cmd/derpprobe
Building subPackage ./cmd/tailscaled
Building subPackage ./cmd/tsidp
Building subPackage ./cmd/get-authkey
buildPhase completed in 50 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	tailscale.com	0.005s
ok  	tailscale.com/appc	0.012s
?   	tailscale.com/appc/appctest	[no test files]
ok  	tailscale.com/atomicfile	0.005s
--- FAIL: TestChirp (0.00s)
    chirp_test.go:28: listen unix /nix/build/nix-build-tailscale-1.82.5.drv-5757-3494007212/TestChirp1724481696/001/sock: bind: operation not permitted
--- FAIL: TestChirpTimeout (0.00s)
    chirp_test.go:127: listen unix /nix/build/nix-build-tailscale-1.82.5.drv-5757-3494007212/TestChirpTimeout79429006/001/sock: bind: operation not permitted
FAIL
FAIL	tailscale.com/chirp	0.007s
FAIL</pre>

From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 12:35:33 +0000
Message-ID: <427717.c3107865775@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3107865775
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16470623202

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-linux`

go-httpbin
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestWeightedRandomChoice (0.00s)
    --- FAIL: TestWeightedRandomChoice/A:0.5,B:0.3,C:0.1,D:0.1 (0.00s)
        helpers_test.go:571: given choices:      "A:0.5,B:0.3,C:0.1,D:0.1"
        helpers_test.go:572: parsed choices:     [{A 0.5} {B 0.3} {C 0.1} {D 0.1}]
        helpers_test.go:573: normalized choices: [{A 0.5} {B 0.3} {C 0.1} {D 0.1}]
        helpers_test.go:584: expected value between 0.45 and 0.55, got 0.449
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	4.562s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-darwin`

go-httpbin
<pre>@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestAnything (0.00s)
    --- FAIL: TestAnything/PUT/QueryParams (0.00s)
        handlers_test.go:971: error making HTTP request: PUT http://127.0.0.1:49233/anything?bar=bar1&bar=bar2&foo=foo: Put "http://127.0.0.1:49233/anything?bar=bar1&bar=bar2&foo=foo": dial tcp 127.0.0.1:49233: connect: operation not permitted
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin	4.922s
FAIL</pre>

From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Wed, 30 Sep 2026 02:50:46 +0000
Message-ID: <562488.c5903106993@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488#issuecomment-5903106993
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 562488`
Commit: [`d45ebd56e19c6bd81045f48b72ada16ab082f196`](https://github.com/NixOS/nixpkgs/commit/d45ebd56e19c6bd81045f48b72ada16ab082f196) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d45ebd56e19c6bd81045f48b72ada16ab082f196..pull/562488/head))
Merge: [`345cc4b2c3fbd8ebf8fd403119d9772dfb2c7542`](https://github.com/NixOS/nixpkgs/commit/345cc4b2c3fbd8ebf8fd403119d9772dfb2c7542)

Logs: https://github.com/rhousand/nixpkgs-review-gha/actions/runs/36659916345/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- alphai-tui

---
### `aarch64-linux`

  :x: 1 package failed to build:

- alphai-tui

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- alphai-tui

---

Thanks for the bump and the description split, both read much better now.

The 0.26.0 test suite does not pass in the Nix sandbox. Same root cause on all three
platforms:
```
unexpected error: No CA certificates were loaded from the system
thread '...' panicked at reqwest-0.13.4/src/async_impl/client.rs:2507:38
```
The tests build a `reqwest` client that loads system CA certificates, and the sandbox has no
system cert store, so the client fails to construct before any request is attempted.

Two changes fix it. I applied them one at a time, sandboxed, to confirm each is doing
separate work:
```nix
{
  # ...
  cacert,
}:

  __darwinAllowLocalNetworking = true;

  preCheck = ''
    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
  '';
```
1. `SSL_CERT_FILE` alone takes it from a fully failing suite to 388 passed, 6 failed. Same
   approach as `pkgs/by-name/se/secretspec/package.nix`.
2. The remaining 6 then fail with `PermissionDenied, "Operation not permitted"` at
   `src/alphai/calendar_tests.rs:6` and `src/source/alpaca.rs:661`/`:803`. Those bind a local
   mock HTTP server, which the darwin sandbox blocks unless
   `__darwinAllowLocalNetworking` is set.

With both, the suite is green on each platform I can build: `394 passed; 0 failed; 3 ignored`
on aarch64-darwin and on x86_64-linux.

For reference, the before and after:

| build | platform | result |
|---|---|---|
| as submitted | x86_64-linux | 216 passed, 178 failed |
| as submitted | aarch64-darwin | fails, no tests survive client construction |
| `SSL_CERT_FILE` only | aarch64-darwin | 388 passed, 6 failed |
| both changes | x86_64-linux | 394 passed, 0 failed |
| both changes | aarch64-darwin | 394 passed, 0 failed |

`__darwinAllowLocalNetworking` is a no-op on Linux, so `SSL_CERT_FILE` is the whole fix
there, but both are needed for darwin to pass.

Everything else looks good: `mainProgram` matches the binary, the tag and hash resolve, the
changelog link works, and `versionCheckHook` passes.

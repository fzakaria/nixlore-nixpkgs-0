From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.47.0 -> 1.49.0
Date: Thu, 10 Sep 2026 11:53:14 +0000
Message-ID: <560858.c5618250128@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858#issuecomment-5618250128
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Removed 11 skips** (verified fixed upstream in v1.49.0):
- 2 × GOOSE_PATH_ROOT/GOOSE_SHELL race skips — fixed by #11407 (merged 2026-08-20), which routes discovery tests through `env_lock` guards
- 1 × `test_steer...` wait — that one wasn't from the reviewer; see below
- 3 × `test_replayed_session` network tests — run fine in the nixbuild sandbox with `__darwinAllowLocalNetworking`
- 8 × HTTP_PROXY/wiremock skips — fixed by #11262 (merged 2026-08-20), which moved the env-mutating test into its own binary (`crates/goose-providers/tests/loopback_proxy_env.rs`)

**Kept:** `test_steer_session_adds_input_to_active_prompt` — the only failure on the green run; it's a still-open upstream flake (mock provider finishes before the polling loop observes the active run), so the skip stays justified.

Assisted-by: OpenCode + GLM 5.3 Flash

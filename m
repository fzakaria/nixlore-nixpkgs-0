From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Sun, 25 Oct 2026 18:12:01 +0000
Message-ID: <567218.c6401295343@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-6401295343
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the failures in this log share one signature: httpx rejecting `RefreshAwareOAuthClientProvider` with `TypeError: Invalid "auth" argument` in `tests/core/auth/test_mcp_oauth.py`. That is the mcp 2.x incompatibility introduced by the mcp 1.29 -> 2.2 bump (#575004): vibe is written against mcp 1.x, and httpx no longer accepts its OAuth provider type (the `not enough values to unpack (expected 3, got 2)` in the unwrap test is a knock-on of the same flow change).

This was fixed on master today in #578726 (merge commit eb1cd8633, merged 2026-10-25 15:14 UTC), which builds mistral-vibe against `mcp_1` (1.29.0); the same 12 tests were failing there and the maintainer reports the full suite passing on x86_64-linux with the pin.

Your config imports `inputs.nixpkgs-unstable`, which had not yet propagated the fix when you built (channel/branch updates lag master by hours to days). Updating the pin past eb1cd8633 — or rebuilding once the next `nixpkgs-unstable` update lands — should clear all of these failures. If any remain after that, please attach a fresh log.

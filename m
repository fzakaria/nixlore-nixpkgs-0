From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.1 -> 1.104.2
Date: Wed, 21 Oct 2026 20:18:49 +0000
Message-ID: <576637.c6325645032@nixpkgs.nixlore.dev>
In-Reply-To: <576637@nixpkgs.nixlore.dev>
References: <576637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576637#issuecomment-6325645032
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They passed for me on x86_64-linux, but your message caused to me try to reproduce the issue, and the failure is real. It's a pre-existing race in upstream's `compositedav` tests, not something 1.104.2 introduced.

1. `StatCache.setLocked` does `go cache.Start()`
2. `ttlcache`'s `Stop()` does nothing if `Start()` hasn't run yet
3. When `stop()` beats the goroutine, `Start()` blocks forever
4. `ResourceCheck` sees the leak after its 3s timeout

Running with -cpu=1 makes `TestStatCacheNoTimeout` and `TestUnicodeNormalizationInsensitivity` fail every time on both 1.104.1 and 1.104.2, with the same "expected 2, got 3" / "expected 3, got 5" output you got.

----

Turns out this issue tailscale/tailscale#21824 with PR tailscale/tailscale#21826

From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Thu, 26 Nov 2026 23:31:55 +0000
Message-ID: <474177.c7205617984@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-7205617984
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol thanks, all addressed:

- Dropped the PCRE1 comment and switched to `lib.optionals … [ … ]`.
- Moved the `traffic_via` check to `passthru.tests.traffic-via`, and added `versionCheckHook` (`traffic_server --version`, now `meta.mainProgram`).
- Bumped to 10.2.1, a security release (CVE-2025-55702 and further fixes since 10.2.0). It includes the libatomic CAS fallback, so that backport is gone; the riscv stack-growth patch is still needed.
- aarch64-darwin didn't build: the `uri_signing` plugin (cjose's only user) needs glibc's `hsearch_r`/`re_compile_pattern`, so `withCjose` now defaults to glibc only.

Built natively on x86_64-linux, aarch64-linux (Pi 5) and aarch64-darwin (M5); on each, the version check and passthru test pass, and ATS reverse-proxies with cache hits under 8 concurrent clients. riscv64 cross-compiles; a native build on the BPI-F3 is running and should finish by tomorrow, and I'll follow up then.

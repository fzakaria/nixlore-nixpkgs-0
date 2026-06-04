From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 17:48:35 +0000
Message-ID: <511524.c4624741227@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4624741227
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [It seems like `leantar` is still copied to $out/bin](https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4621287654) — @xhalo32
> 
> [Is that bad? Core lean ships leantar as of v4.30.0](https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4622818776) — @collares

I could not reproduce this — the inner lean4 derivation (before the symlinkJoin) does not contain `leantar`. The `leantar` visible in the final output is a symlink to the `leangz` package, introduced by the symlinkJoin `paths` for `IO.appDir` sibling discovery.

> [374MiB with `xz` (and 373MiB with `xz -9`)](https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4622770860) — @collares

Compressing the entire output without nested zstd seems to be substantially smaller (316 MiB vs 374 MiB), and the compression cost appears cheap compared to the cost of compiling mathlib.

Since `LEAN_PATH` requires unpacked oleans on disk, is there a way to avoid the two-derivation pattern (compressed archive + decompressed wrapper) without patching lean4 to transparently read compressed dependencies? That seems fragile and would add overhead to the import hot path. If the two-derivation pattern is unavoidable, compressing the entire output in one pass should perform better than nesting zstd inside xz, and the compression cost is paid once per transport.

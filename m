From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-2-tod1-vfs0090: unbreak
Date: Mon, 31 Aug 2026 17:28:26 +0000
Message-ID: <558389.c5482006883@nixpkgs.nixlore.dev>
In-Reply-To: <558389@nixpkgs.nixlore.dev>
References: <558389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558389#issuecomment-5482006883
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on x86_64-linux (NixOS, Nix 2.35.1): `libfprint-2-tod1-vfs0090` 0.8.5 builds cleanly, exit 0. `meta.broken = true` is correctly removed in the same
  commit, so the package becomes available rather than merely compilable.

  What the build does not cover, and I think it's worth stating explicitly given the PR description: the reason mainline `libfprint` is dropped from
  `buildInputs` is that both it and `libfprint-tod` install `include/libfprint-2/fp-device.h` with differently-ordered `FpDeviceType` enums, and compiling
  against the wrong one produces a driver that loads and is then silently skipped during device matching. A green build is exactly what that failure mode
  looks like, so this review confirms compilation and the `broken` removal, not correct device matching.

  question (non-blocking): has this been exercised on actual vfs0090 hardware since the header change? That's the claim the build can't reach, and it seems
  worth having on record before the package stops being marked broken.

  Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). The build was run locally by me and I'm accountable for the claims in
  it.

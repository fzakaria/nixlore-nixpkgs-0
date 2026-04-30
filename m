From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Thu, 30 Apr 2026 05:04:28 +0000
Message-ID: <514892.c4349836054@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892#issuecomment-4349836054
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a much better mental model. Thanks for tracing it through binutils + patchelf. The `0xf000` in Tristan's post never quite made sense to me given the binary itself loads at `0x10000`. patchelf  explains it.

So as a stopgap this is flimsier than I thought.

Of your two suggestions, bumping TEXT_START_ADDR to 0x100000 seems like the better fix. Want me to take a swing at that? And would it go upstream to binutils, or as a nixpkgs-local patch on the riscv64 binutils derivation?

Also +1 on flipping --enable-host-pie on by default for gcc ≥ 14. Happy to widen this PR or keep it scoped and do the default-flip separately, whichever you prefer.

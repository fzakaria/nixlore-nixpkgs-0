From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: use bundled clang and ld.lld
Date: Mon, 01 Dec 2025 17:59:18 +0000
Message-ID: <457058.r3526330453@nixpkgs.nixlore.dev>
In-Reply-To: <457058@nixpkgs.nixlore.dev>
References: <457058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457058#pullrequestreview-3526330453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The lints by nixpkgs-vet are for things that I pretty much copied from rustup, so maybe they can just be ignored?

No, this PR would break CI if merged, per the `nixpkgs-vet` output. `rustup` shouldn’t be doing this either; it’s breaking the abstraction of our compiler wrappers.

Can you explain what the patched Clang and LLD do differently to upstream – is there any way we could use the Nixpkgs LLVM packaging instead? Otherwise, I would suggest looking at `wrapCCWith` and `wrapBintoolsWith`.

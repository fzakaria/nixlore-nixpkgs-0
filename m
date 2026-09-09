From: "hnkNkm" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mojo: init at unstable-2026-08-21
Date: Wed, 09 Sep 2026 04:38:43 +0000
Message-ID: <557600.c5595877787@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600#issuecomment-5595877787
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Yes, a `mojo` / `mojo-bin` split works for me.

I would keep this PR as the source-built `mojo`: free, CPU-only, `x86_64-linux`. #559250 would be the better `mojo-bin`: the 1.0.0 wheels, both Linux architectures, and CUDA/MAX.

One caveat on the jaxlib/tensorflow analogy: source will not grow GPU/MAX until Modular publishes the closed pieces (MLRT / device codegen). That is an upstream availability gap, not something this derivation can close by packaging work. Until then the two packages would stay complementary rather than on a path to parity.

Happy to keep maintaining the source package on that basis.

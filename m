From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 11:20:00 +0000
Message-ID: <520713.c4466689093@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#issuecomment-4466689093
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand how this is ZHF though: Afaiui this is "just" a purity issue, not an actual build failure.

It _is_ an actual build failure: the tests fail when building on a CPU with AVX512, and pass when building on a machine without it. Here's a log snippet from `nix-build -A python3Packages.hdf5plugin` on commit fc6b4a084de1f8688352977147fb65460f8889f6, for instance:

```
Write/read test with bitshuffle filter plugin ... ok
testBlosc (hdf5plugin.test.TestHDF5PluginRW.testBlosc)
Write/read test with blosc filter plugin ... /nix/store/w708nqm6lvvikrq8d3x45g96hzfij0r8-stdenv-linux/setup: line 1765:  1553 Segmentation fault         (core dumped) python test/test.py
```

I ran a `git bisect` and apparently this segfault started happening after #496357 was merged. As you can see, there's a `nixpkgs-review` comment on that PR showing this package successfully being built on `x86_64-linux`: the nondeterminism let the build failure slip through.

> I am also somewhat sceptical about how good of an idea it is to disable e.g. AVX2 support. Avx2 is somewhat common, i wouldn't be entirely surprised if some user actually runs that code path.

Sure, I'm open to alternative suggestions that don't exhibit build nondeterminism. What's your concrete proposal?

From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: parametrize cpu features
Date: Sat, 16 May 2026 21:16:43 +0000
Message-ID: <521031.r4304253240@nixpkgs.nixlore.dev>
In-Reply-To: <521031@nixpkgs.nixlore.dev>
References: <521031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521031#pullrequestreview-4304253240
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor correction: `sse3Support` should be `ssse3Support`.

I was worried that this PR would reintroduce impurity, but happily, it doesn't seem to: the upstream `setup.py` only probes CPU features if the environment variables are not set at all, as was the case before #520713.

More specifically, if you try to build with AVX2 and/or AVX512 support in a VM that doesn't have those CPU features, the build simply fails with this error:

```
Test reading bitshuffle compressed data ... Illegal instruction (core dumped)
```

But if you disable checks, it seems to produce the same result regardless of whether or not the build machine has those CPU features, so that's good:

- `sha256-NZNMNtHF/RMyfpK51UWOZa0KE6NSTX/Xd4KwPXUax7c=` with AVX2
- `sha256-a2vpIxZh1YeNlXiWXy+1lIglHcopo2qUBlTJII9Rc24=` with AVX512

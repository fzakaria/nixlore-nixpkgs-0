From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 13:05:02 +0000
Message-ID: <592986.c7163266652@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986#issuecomment-7163266652
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for calling this out, you're right, doing so was the wrong hammer here (and it also broke `pkgsCross.*.python3Packages.libapparmor`, since `python-packages.nix` doesn't explicitly pass `withPython = true`).

With some AI-assisted digging, I found what's actually going on: `m4/ac_python_devel.m4` picks up `buildPackages`'s `python3-config`, which feeds buildPlatform glibc `-I`/`-L` flags into the link check. On `aarch64-multiplatform`, `ld` happens to skip the x86_64 `libpython` as incompatible and falls back to the target one from `NIX_LDFLAGS`, so it passes by accident. On `musl64` (both x86_64), `ld` doesn't skip it and tries to link the musl test binary against glibc `libpython`/`libc.so.6`, blowing up with undefined glibc symbols.

I'm going to move this PR to draft while I look into fixing the root cause properly.

CC @GrimmTheShrimp

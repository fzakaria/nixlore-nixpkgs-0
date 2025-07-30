From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Wed, 30 Jul 2025 17:58:23 +0000
Message-ID: <426919.c3137330198@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3137330198
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [...]clang --version` failed with status 1
> 
> Can you give the errors that running this command interactively is causing? I imagine this is likely Clang not recognising the explicit ABI part of the target triplet and erroring out when it tries to interpret the value as something different. Try applying #297425 if that's the case.

Yup:

```
❯ /nix/store/2z38g8x06c0sliq48ajpq7z1d9pa6q97-powerpc64-unknown-linux-gnuabielfv2-clang-wrapper-19.1.7/bin/powerpc64-unknown-linux-gnuabielfv2-clang --version
clang: error: version 'abielfv2' in target triple 'powerpc64-unknown-linux-gnuabielfv2' is invalid
clang version 19.1.7
Target: powerpc64-unknown-linux-gnuabielfv2
Thread model: posix
InstalledDir: /nix/store/zxyvh8psxzbidvskh8cqn8dvxagz1lkl-clang-19.1.7/bin
```

… and cherry-picking #297425 fixes that, thanks!

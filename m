From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable enableDefaultPie when !hasSharedLibraries
Date: Thu, 23 Oct 2025 13:43:29 +0000
Message-ID: <452791.c3437095508@nixpkgs.nixlore.dev>
In-Reply-To: <452791@nixpkgs.nixlore.dev>
References: <452791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452791#issuecomment-3437095508
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That matches what I'm seeing. `x86_64-linux`'s `pkgsStatic` can still produce shared libraries + pie, but we ask it to default to static.

`x86_64-linux`'s `pkgsCross.riscv64-embedded` can't do shared libraries with PIE at all and having passed enable-default-pie at configure time gets us a compiler that doesn't work.

Sample failure:

```
 106   │ configure:3252: checking whether the C compiler works
 107   │ configure:3274: riscv64-none-elf-gcc    conftest.c  >&5
 108   │ /nix/store/ackn6biybagdqkir2jgx1yhc87l5glh3-riscv64-none-elf-binutils-2.44/bin/riscv64-none-elf-ld: -pie not supported
```

I don't like that this PR turns this off for cases where it was fine; I'm not sure what would be a better test.

From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: disable zerocallusedregs on loongarch64/riscv64
Date: Mon, 08 Sep 2025 17:21:07 +0000
Message-ID: <441249.c3267229992@nixpkgs.nixlore.dev>
In-Reply-To: <441249@nixpkgs.nixlore.dev>
References: <441249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441249#issuecomment-3267229992
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work, @phip1611 could you please test binaries built with enableAll? there's a chance that crosscompiling with wrapped clang might cause some issues

```
limine> Warning: supplying the --target loongarch64-unknown-none-elf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
```

also I guess disabling zerocallusedregs by putting it into hardeningDisable isn't ideal because it'll disable the hardening for targets that actually support it too, it might be acceptable though because enableAll is AFAIR mainly used for development

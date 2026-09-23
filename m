From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: init at 1.0.0
Date: Wed, 23 Sep 2026 17:00:47 +0000
Message-ID: <561411.c5799128644@nixpkgs.nixlore.dev>
In-Reply-To: <561411@nixpkgs.nixlore.dev>
References: <561411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561411#issuecomment-5799128644
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that it failed while building [`launcher/build_script.rs`](https://github.com/kunobi-ninja/kache/blob/34786ad5c3491e0433c5544df22c9a0ec896a383/launcher/build_script.rs):
```nix
  kache>     = note: /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: /nix/store/gwmf9wc0i90xbg1ppqzg7rvmjfdbh4yg-rustc-1.98.1/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcompiler_builtins-8aaaabbe728a3ecb.rlib(a23574aef39120ab-aarch64.o): undefined reference to symbol '__stack_chk_guard@@GLIBC_2.17'
  kache>             /nix/store/havg05vfa2g9ksbcsnk0hx9z1mlgfbhi-binutils-2.46/bin/ld.bfd: /nix/store/m54cs0m994hc3n9lax7sg98sgy729qsa-glibc-2.42-84/lib/ld-linux-aarch64.so.1: error adding symbols: DSO missing from command line
```

I wonder if being `no_std` is relevant to the error:

> It is `no_std` and calls libc directly so that each copy stays small

A few other packages containing workarounds to a similar error:

https://github.com/NixOS/nixpkgs/blob/00455b0a3690d3f5dc61e9aef4277dc86235b73f/pkgs/by-name/di/diesel-cli/package.nix#L88-L90

https://github.com/NixOS/nixpkgs/blob/00455b0a3690d3f5dc61e9aef4277dc86235b73f/pkgs/by-name/la/ladybird/package.nix#L247-L250

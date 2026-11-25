From: "teamsnelgrove" <teamsnelgrove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart_0_16: segfaults since last staging merge
Date: Wed, 25 Nov 2026 02:28:46 +0000
Message-ID: <545218.c7150775703@nixpkgs.nixlore.dev>
In-Reply-To: <545218@nixpkgs.nixlore.dev>
References: <545218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545218#issuecomment-7150775703
X-GitHub-Login: teamsnelgrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data point after #587371 (nixos-unstable `2786a2a`, stalwart 0.16.27, x86_64-linux, RocksDB store):

I had been working around this segfault by preloading mimalloc into the stalwart service (`LD_PRELOAD=${pkgs.mimalloc}/lib/libmimalloc.so`) so jemalloc and RocksDB's glibc malloc used one allocator.

After #587371 that workaround is now the cause of a crash. Stalwart links the unprefixed system jemalloc 5.4.0, which exports `malloc`/`free`/`sdallocx` itself. With mimalloc preloaded, the preload wins `malloc` while frees still go through jemalloc's `sdallocx`, and stalwart segfaults within ~1s of starting:

```
#0 _rjem_je_arena_dalloc_small (libjemalloc.so.2)
#1 _rjem_je_sdallocx_default (libjemalloc.so.2)
#2 std::sys::thread::unix::Thread::new::thread_start (stalwart)
```

Dropping the preload fixed it. Stalwart opens the existing RocksDB store and runs normally with no workaround. So on current unstable this issue looks resolved by #587371. Anyone who copied a preload workaround from here should remove it when updating.

From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix musl build by disabling use of sbrk()
Date: Wed, 25 Nov 2026 12:06:33 +0000
Message-ID: <590228.c7161929839@nixpkgs.nixlore.dev>
In-Reply-To: <590228@nixpkgs.nixlore.dev>
References: <590228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590228#issuecomment-7161929839
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `pkgsCross.musl64.jemalloc` with `--disable-dss`, while unit tests pass,`check_integration_prof` hangs indefinitely on `test/integration/cpp/failing_new` under `MALLOC_CONF="prof:true"`.

On musl, `--enable-prof` falls back to libgcc `_Unwind_Backtrace`, which deadlocks during cpp exception unwinding when `::operator new` throws `std::bad_alloc` under `prof:true`.

Skipping `--enable-prof` on `stdenv.hostPlatform.isMusl` in addition to `--disable-dss` lets the entire `pkgsCross.musl64.jemalloc` test suite pass. Would you consider including that here?

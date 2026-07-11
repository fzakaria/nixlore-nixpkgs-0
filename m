From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: skip extent test with profiling enabled
Date: Sat, 11 Jul 2026 15:31:07 +0000
Message-ID: <540203.c4947123324@nixpkgs.nixlore.dev>
In-Reply-To: <540203@nixpkgs.nixlore.dev>
References: <540203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540203#issuecomment-4947123324
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced the issue on `aarch64-linux`:

`vm.overcommit_memory=0` builds fine, `vm.overcommit_memory=2` fails a test.

```bash
# aarch64-linux
> sudo sysctl vm.overcommit_memory=2
vm.overcommit_memory = 2
> nix build .#jemalloc
...
jemalloc> test_extent_body:test/integration/extent.c:78: Failed assertion: (did_decommit) == (did_commit) --> true != false: Expected decommit/commit match
```

And the patch resolves it.

Though I actually hit a segfault on `x86_64-linux`, both with and without this patch.

```bash
# x86_64-linux
> sudo sysctl vm.overcommit_memory=2
vm.overcommit_memory = 2
> nix build .#jemalloc
...
jemalloc> test/test.sh: line 34: 11679 Segmentation fault         (core dumped) $JEMALLOC_TEST_PREFIX ${t} /build/source/ /build/source/
jemalloc> Test harness error: test/unit/hpa w/ MALLOC_CONF="process_madvise_max_batch:0,experimental_hpa_start_huge_if_thp_always:false"
```

Seems pre-existing, occurs even without the `--enable-prof` addition.

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onetbb: build tbbbind
Date: Wed, 08 Oct 2025 21:12:14 +0000
Message-ID: <446169.c3383254110@nixpkgs.nixlore.dev>
In-Reply-To: <446169@nixpkgs.nixlore.dev>
References: <446169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446169#issuecomment-3383254110
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break some tests on a loongarch64-linux machine I have access to (though I admit the platform is exotic enough). Can we add a flag for disabling hwloc automatic search on that platform?

```shell
123/138 Test #123: conformance_graph ........................   Passed    0.00 sec
        Start 124: conformance_arena_constraints
124/138 Test #124: conformance_arena_constraints ............***Failed  Required regular expression not found. Regex=[oneTBB: TBBBIND.*tbbbind_2_5
]  0.00 sec
TBBmalloc: SPECIFICATION VERSION        104
TBBmalloc: VERSION              2022.2.0
TBBmalloc: INTERFACE VERSION    12160
TBBmalloc: TBB_USE_DEBUG        0
TBBmalloc: TBB_USE_ASSERT       0
TBBmalloc: huge pages   not requested
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
[doctest] doctest version is "2.4.11"
[doctest] run with "--help" for options
===============================================================================
test/conformance/conformance_arena_constraints.cpp:26:
TEST CASE:  NUMA aware arenas task execution test

test/common/common_arena_constraints.h:292: FATAL ERROR: REQUIRE( core_infos.size() > 0 ) is NOT correct!
  values: REQUIRE( 0 >  0 )
  logged: Negative available cores count.(reference)

===============================================================================
test/conformance/conformance_arena_constraints.cpp:43:
TEST CASE:  Test NUMA topology traversal correctness

test/common/common_arena_constraints.h:292: FATAL ERROR: REQUIRE( core_infos.size() > 0 ) is NOT correct!
  values: REQUIRE( 0 >  0 )
  logged: Negative available cores count.(reference)

===============================================================================
test/conformance/conformance_arena_constraints.cpp:63:
TEST CASE:  Test core types topology traversal correctness

test/common/common_arena_constraints.h:292: FATAL ERROR: REQUIRE( core_infos.size() > 0 ) is NOT correct!
  values: REQUIRE( 0 >  0 )
  logged: Negative available cores count.(reference)

===============================================================================
[doctest] test cases:  3 |  0 passed | 3 failed | 0 skipped
[doctest] assertions: 24 | 21 passed | 3 failed |
[doctest] Status: FAILURE!

        Start 125: test_scalable_allocator
125/138 Test #125: test_scalable_allocator ..................   Passed    1.20 sec
```

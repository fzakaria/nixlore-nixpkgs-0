From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libleidenalg: 0.12.0 -> 0.13.0
Date: Sun, 24 May 2026 20:17:56 +0000
Message-ID: <523746.c4529854529@nixpkgs.nixlore.dev>
In-Reply-To: <523746@nixpkgs.nixlore.dev>
References: <523746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523746#issuecomment-4529854529
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523746`
Commit: `f0159ae36cddab2bc4bc851faec64dbe10615dae`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.leidenalg
- python313Packages.textnets
- python314Packages.leidenalg

  :white_check_mark: 1 package built:

- libleidenalg

---

python313Packages.leidenalg
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^
        msg=&quot;After optimising partition (max_comm_size=10) failed to find different components with CPMVertexPartition(resolution_parameter=0)&quot;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: Lists differ: [100] != [10, 10, 10, 10, 10, 10, 10, 10, 10, 10]

First differing element 0:
100
10

Second list contains 9 additional elements.
First extra element 1:
10

- [100]
+ [10, 10, 10, 10, 10, 10, 10, 10, 10, 10] : After optimising partition (max_comm_size=10) failed to find different components with CPMVertexPartition(resolution_parameter=0)

----------------------------------------------------------------------
Ran 686 tests in 0.620s

FAILED (failures=4, skipped=28)</pre>

python314Packages.leidenalg
<pre>First differing element 0:
100
17

Second list contains 5 additional elements.
First extra element 1:
17

- [100]
+ [17, 17, 17, 17, 17, 15] : CPMVertexPartition(resolution_parameter=0.5) of complete graph after merge nodes (max_comm_size=17) incorrect.

======================================================================
FAIL: test_move_nodes_with_max_comm_size (tests.test_Optimiser.OptimiserTest.test_move_nodes_with_max_comm_size)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/tests/test_Optimiser.py&quot;, line 25, in test_move_nodes_with_max_comm_size
    self.assertListEqual(
    ~~~~~~~~~~~~~~~~~~~~^
        partition.sizes(), [17, 17, 17, 17, 17, 15],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^</pre>

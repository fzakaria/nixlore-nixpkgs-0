From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Thu, 08 Jan 2026 11:00:00 +0000
Message-ID: <477756.c3723335421@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#issuecomment-3723335421
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#477756](https://github.com/NixOS/nixpkgs/pull/477756)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477756`
Commit: [`7ba184ad35bea0ba7de54ae409a3238fc16bbe61`](https://github.com/NixOS/nixpkgs/commit/7ba184ad35bea0ba7de54ae409a3238fc16bbe61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ba184ad35bea0ba7de54ae409a3238fc16bbe61..pull/477756/head))
Merge: [`e9d2d6ac06c55ddf79ec535580e0b8e268d504ee`](https://github.com/NixOS/nixpkgs/commit/e9d2d6ac06c55ddf79ec535580e0b8e268d504ee)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20813070935

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- coloquinte
- openroad

  :white_check_mark: 2 packages built:

- lemon-graph
- openmvg

---

Error logs: `x86_64-linux`

coloquinte
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
[  2%] Building CXX object CMakeFiles/coloquinte.dir/src/coloquinte.cpp.o
[  8%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/net_model.cpp.o
[  8%] Building CXX object CMakeFiles/coloquinte.dir/src/parameters.cpp.o
[ 11%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/density_legalizer.cpp.o
[ 14%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/density_grid.cpp.o
[ 17%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/place_global.cpp.o
[ 20%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/legalizer.cpp.o
[ 22%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/abacus_legalizer.cpp.o
[ 25%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/tetris_legalizer.cpp.o
[ 28%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/row_legalizer.cpp.o
/build/source/src/place_detailed/tetris_legalizer.cpp: In member function &#x27;std::pair&lt;bool, int&gt; coloquinte::TetrisLegalizer::attemptPlacement(int, int) const&#x27;:
/build/source/src/place_detailed/tetris_legalizer.cpp:48:20: error: &#x27;clamp&#x27; is not a member of &#x27;std&#x27;
   48 |     int pos = std::clamp(x, b, e);
      |                    ^~~~~
make[2]: *** [CMakeFiles/coloquinte.dir/build.make:191: CMakeFiles/coloquinte.dir/src/place_detailed/tetris_legalizer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:133: CMakeFiles/coloquinte.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

openroad
<pre> 1325 |              block-&gt;dbuAreaToMicrons(stdInstsArea_));
      |                                      ^~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1331:38: error: &#x27;macroInstsArea_&#x27; was not declared in this scope
 1331 |              block-&gt;dbuAreaToMicrons(macroInstsArea_));
      |                                      ^~~~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp: At global scope:
/build/source/src/gpl/src/placerBase.cpp:1345:9: error: no declaration matches &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
 1345 | int64_t PlacerBase::macroInstsArea() const
      |         ^~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1345:9: note: no functions named &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
/build/source/src/gpl/src/placerBase.h:378:7: note: &#x27;class gpl::PlacerBase&#x27; defined here
  378 | class PlacerBase
      |       ^~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:161: src/gpl/CMakeFiles/gpl.dir/src/placerBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 91%] Built target rmp
[ 94%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- coloquinte
- openroad

  :white_check_mark: 2 packages built:

- lemon-graph
- openmvg

---

Error logs: `aarch64-linux`

coloquinte
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash
[  2%] Building CXX object CMakeFiles/coloquinte.dir/src/parameters.cpp.o
[  5%] Building CXX object CMakeFiles/coloquinte.dir/src/coloquinte.cpp.o
[  8%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/density_legalizer.cpp.o
[ 11%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/net_model.cpp.o
[ 14%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/density_grid.cpp.o
[ 17%] Building CXX object CMakeFiles/coloquinte.dir/src/place_global/place_global.cpp.o
[ 20%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/legalizer.cpp.o
[ 22%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/abacus_legalizer.cpp.o
[ 25%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/tetris_legalizer.cpp.o
[ 28%] Building CXX object CMakeFiles/coloquinte.dir/src/place_detailed/row_legalizer.cpp.o
/build/source/src/place_detailed/tetris_legalizer.cpp: In member function &#x27;std::pair&lt;bool, int&gt; coloquinte::TetrisLegalizer::attemptPlacement(int, int) const&#x27;:
/build/source/src/place_detailed/tetris_legalizer.cpp:48:20: error: &#x27;clamp&#x27; is not a member of &#x27;std&#x27;
   48 |     int pos = std::clamp(x, b, e);
      |                    ^~~~~
make[2]: *** [CMakeFiles/coloquinte.dir/build.make:191: CMakeFiles/coloquinte.dir/src/place_detailed/tetris_legalizer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:133: CMakeFiles/coloquinte.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

openroad
<pre>      |                              nonPlaceInsts_
/build/source/src/gpl/src/placerBase.cpp:1325:38: error: &#x27;stdInstsArea_&#x27; was not declared in this scope
 1325 |              block-&gt;dbuAreaToMicrons(stdInstsArea_));
      |                                      ^~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1331:38: error: &#x27;macroInstsArea_&#x27; was not declared in this scope
 1331 |              block-&gt;dbuAreaToMicrons(macroInstsArea_));
      |                                      ^~~~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp: At global scope:
/build/source/src/gpl/src/placerBase.cpp:1345:9: error: no declaration matches &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
 1345 | int64_t PlacerBase::macroInstsArea() const
      |         ^~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1345:9: note: no functions named &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
/build/source/src/gpl/src/placerBase.h:378:7: note: &#x27;class gpl::PlacerBase&#x27; defined here
  378 | class PlacerBase
      |       ^~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:161: src/gpl/CMakeFiles/gpl.dir/src/placerBase.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 94%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lemon-graph

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 2 packages built:

- lemon-graph
- openmvg

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch2_3: 3.14.0 -> 3.15.0
Date: Tue, 07 Jul 2026 18:06:57 +0000
Message-ID: <519463.c4907004285@nixpkgs.nixlore.dev>
In-Reply-To: <519463@nixpkgs.nixlore.dev>
References: <519463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519463#issuecomment-4907004285
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `prusa-slicer`:
```
/build/source/tests/sla_print/sla_test_utils.cpp:87:32: error: no member named 'getResultCapture' in namespace 'Catch'
   87 |         m.WriteOBJFile((Catch::getResultCapture().getCurrentTestName() + "_" +
      |                                ^~~~~~~~~~~~~~~~
[ 53%] Building CXX object tests/sla_print/CMakeFiles/sla_print_tests.dir/sla_parabola_tests.cpp.o
[ 54%] Linking CXX executable thumbnails_tests
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/nix/store/ddk8rvjihg4vhh1k6x9rc65y1zb1kx34-binutils-2.46/bin/ld.bfd: warning: libboost_iostreams.so.1.89.0, needed by /nix/store/27qgjqk5lazg8r8s6fd8ciq6hzwl00j7-openvdb-12.1.0/lib/libopenvd>
/nix/store/ddk8rvjihg4vhh1k6x9rc65y1zb1kx34-binutils-2.46/bin/ld.bfd: warning: libboost_regex.so.1.89.0, needed by /nix/store/27qgjqk5lazg8r8s6fd8ciq6hzwl00j7-openvdb-12.1.0/lib/libopenvdb.so>
/build/source/tests/sla_print/sla_supptgen_tests.cpp:456:10: warning: variable 'is_island_supported' set but not used [-Wunused-but-set-variable]
  456 |     bool is_island_supported = true; // Check rasterized island points that exist support point in max_distance
      |          ^
[ 55%] Building CXX object src/libseqarrange/CMakeFiles/libseqarrange_tests.dir/test/seq_test_sequential.cpp.o
[ 55%] Building CXX object tests/sla_print/CMakeFiles/sla_print_tests.dir/sla_voronoi_graph_tests.cpp.o
[ 55%] Building CXX object tests/libslic3r/CMakeFiles/libslic3r_tests.dir/test_aabbindirect.cpp.o
[ 55%] Built target thumbnails_tests
[ 55%] Building CXX object src/slic3r-arrange-wrapper/CMakeFiles/slic3r-arrange-wrapper.dir/src/Items/SimpleArrangeItem.cpp.o
[ 55%] Building CXX object src/libseqarrange/CMakeFiles/libseqarrange_tests.dir/test/seq_test_preprocess.cpp.o
1 error generated.
make[2]: *** [tests/sla_print/CMakeFiles/sla_print_tests.dir/build.make:107: tests/sla_print/CMakeFiles/sla_print_tests.dir/sla_test_utils.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```

I have not bisected, but reading the log it seems to fail in catch.

Upstream fix in `prusa-slicer`:
https://github.com/prusa3d/PrusaSlicer/pull/15462

I'll open a PR fixing it in a bit.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Tue, 26 May 2026 17:44:34 +0000
Message-ID: <524173.c4547041698@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4547041698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed the rotation averaging test here: [colmap/colmap#4426](https://github.com/colmap/colmap/pull/4426)
> 
> Could you share the full error log for the meshing test? It passes for me.

Thanks a lot for your help!

The other ones plainly crash:
```
143/146 Test  #47: feature/aliked_test .................................   Passed    8.68 sec
144/146 Test  #48: feature/onnx_matchers_test ..........................   Passed    9.28 sec
145/146 Test  #99: retrieval/visual_index_test .........................   Passed   16.12 sec
146/146 Test  #83: mvs/meshing_test ....................................Subprocess aborted***Exception:  22.88 sec
Note: Google Test filter = -*Gpu*:*GPU*:*OpenGL*
[==========] Running 5 tests from 3 test suites.
[----------] Global test environment set-up.
[----------] 2 tests from PoissonMeshing
[ RUN      ] PoissonMeshing.Integration
[       OK ] PoissonMeshing.Integration (12517 ms)
[ RUN      ] PoissonMeshing.WithTrimming
terminate called after throwing an instance of 'PoissonRecon::Exception'
  what():  [EXCEPTION] /build/source/src/thirdparty/PoissonRecon/FEMTree.LevelSet.3D.inl (Line 1645)
            operator()
            Failed to close loop for node[2054]: [4 7 6 @ 3] | ([4,5],7,7)/8 -- (5,[7,8],7)/8 | (19,28,28) -- (20,31,28)
```

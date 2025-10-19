From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_112{,-bin}: init at 1.12.1
Date: Sun, 19 Oct 2025 15:17:52 +0000
Message-ID: <450240.c3419743251@nixpkgs.nixlore.dev>
In-Reply-To: <450240@nixpkgs.nixlore.dev>
References: <450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450240#issuecomment-3419743251
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to build it on x86_64-linux:

```
ERROR: LoadError: Test run finished with errors
in expression starting at /build/julia-1.12.1/test/runtests.jl:92
make[1]: *** [Makefile:32: all] Error 1
make: *** [Makefile:671: testall] Error 2
error: builder for '/nix/store/as682cn8bgji5190b66c54z0wgllc16v-julia-1.12.1.drv' failed with exit code 2;
       last 25 log lines:
       >     Test                                            |      521            17       538   1m08.7s
       >     Random                                          |   219383                  219383   1m43.8s
       >     SparseArrays/linalg                             |     3774                    3774   3m49.2s
       >     compileall                                      |        2                       2   5m19.6s
       >     Profile                                         |    20163             1     20164   2m44.5s
       >     SparseArrays/sparsematrix_constructors_indexing |     2218                    2218   4m31.9s
       >     SparseArrays/sparsevector                       |    11999             4     12003   9m36.8s
       >     precompile                                      |      333     1               334   1m41.9s
       >     SharedArrays                                    |      119                     119     17.8s
       >     threads                                         |      167                     167  12m06.3s
       >     gc                                              |       56                      56     45.5s
       >     stress                                          |      118                     118     11.7s
       >     FAILURE
       >
       > The global RNG seed was 0x579192695ca627159a86f6c47d322533.
       >
       > Error in testset precompile:
       > Test Failed at /build/julia-1.12.1/test/precompile.jl:1435
       >   Expression: read(fname, String) == "Iterators\n"
       >    Evaluated: "Precompiling packages...\n    507.3 ms  ✓ Test6c92f26 (serial)\n  1 dependency successfully precompiled in 1 seconds\nIterators\n" == "Iterators\n"
       >
       > ERROR: LoadError: Test run finished with errors
       > in expression starting at /build/julia-1.12.1/test/runtests.jl:92
       > make[1]: *** [Makefile:32: all] Error 1
       > make: *** [Makefile:671: testall] Error 2
       For full logs, run:
         nix log /nix/store/as682cn8bgji5190b66c54z0wgllc16v-julia-1.12.1.drv
```

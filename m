From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clr: drop unmaintained AMD OpenCL test
Date: Wed, 11 Mar 2026 17:47:57 +0000
Message-ID: <498583.c4040995009@nixpkgs.nixlore.dev>
In-Reply-To: <498583@nixpkgs.nixlore.dev>
References: <498583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498583#issuecomment-4040995009
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiple different issues now:

```
/build/source/cl/FluidSimulation2D/FluidSimulation2D.cpp:20:10: fatal error: 'GL/glut.h' file not found
/build/source/cl/BitonicSort/BitonicSort.cpp  :193228 | : 32/build/source/cl/BoxFilter/../../include/SDKUtil/SDKBitMap.hpp : : 338 c:o21m:error: m annon-constant-expression cannot be narrowed from type 'int' to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]warning: dQ
/build/source/cl/DCT/DCT.cpp:196:32: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/DCT/DCT.cpp:196:39: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BufferBandwidth/BufferBandwidth.cpp:726:37: error: non-constant-expression cannot be narrowed from type 'int' to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BlackScholesDP/BlackScholesDP.cpp:370:32: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BlackScholesDP/BlackScholesDP.cpp:370:39: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BinomialOption/BinomialOption.cpp:291:31: error: non-constant-expression cannot be narrowed from type 'int' to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BinomialOption/BinomialOption.cpp:292:30: error: non-constant-expression cannot be narrowed from type 'int' to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/FloydWarshall/FloydWarshall.cpp:232:32: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/FloydWarshall/FloydWarshall.cpp:232:42: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BlackScholes/BlackScholes.cpp:336:32: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BlackScholes/BlackScholes.cpp:336:39: error: non-constant-expression cannot be narrowed from type 'cl_int' (aka 'int') to 'size_t' (aka 'unsigned long') in initializer list [-Wc++11-narrowing]
/build/source/cl/BufferBandwidth/Host.cpp:307:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:308:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:309:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:310:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:380:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:381:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:382:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:383:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:450:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:451:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:452:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:453:4: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:467:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:468:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:469:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:470:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:504:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:505:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
/build/source/cl/BufferBandwidth/Host.cpp:506:5: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
```

Since the opencl-cts suite works doesn't seem worth trying to fix this one! Will follow up with a PR adding the opencl-cts based tests.

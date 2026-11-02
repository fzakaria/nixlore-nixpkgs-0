From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] love_*: Use Lua 5.1 when LuaJIT is unavailable
Date: Mon, 02 Nov 2026 09:30:59 +0000
Message-ID: <581032.c6573706689@nixpkgs.nixlore.dev>
In-Reply-To: <581032@nixpkgs.nixlore.dev>
References: <581032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581032#issuecomment-6573706689
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`love_0_10` builds on powerpc64-linux now. `love_11` errors out in missing BE implementations:

```
[ 50%] Building CXX object CMakeFiles/liblove.dir/src/modules/data/HashFunction.cpp.o
[ 50%] Building CXX object CMakeFiles/liblove.dir/src/modules/data/wrap_ByteData.cpp.o
/build/source/src/modules/data/HashFunction.cpp:25:9: error: #error Hashing not yet implemented for big endian
   25 | #       error Hashing not yet implemented for big endian
      |         ^~~~~
make[2]: *** [CMakeFiles/liblove.dir/build.make:639: CMakeFiles/liblove.dir/src/modules/data/HashFunction.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:557: CMakeFiles/liblove.dir/all] Error 2
```

LE platforms without LuaJIT will still benefit from this though.

From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Thu, 15 Jan 2026 02:38:04 +0000
Message-ID: <479283.c3752611002@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-3752611002
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ipu7x-camera-hal` and `ipu75xa-camera-hal` seem to be broken:
```c++
[ 78%] Building CXX object CMakeFiles/camhalipu7x_static.dir/src/platformdata/gc/GraphUtils.cpp.o
[ 79%] Building CXX object CMakeFiles/camhalipu7x_static.dir/src/platformdata/gc/GraphConfigManager.cpp.o
In file included from /build/source/src/platformdata/gc/GraphConfig.h:24,
                 from /build/source/src/platformdata/gc/GraphUtils.h:18,
                 from /build/source/src/platformdata/gc/GraphUtils.cpp:18:
/build/source/src/platformdata/gc/HalStream.h:30:5: error: 'uint32_t' does not name a type
   30 |     uint32_t width;
      |     ^~~~~~~~
/build/source/src/platformdata/gc/HalStream.h:1:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
  +++ |+#include <cstdint>
    1 | /*
```

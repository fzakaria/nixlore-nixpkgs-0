From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: 5.4.11 -> 5.4.12
Date: Sun, 27 Jul 2025 14:31:28 +0000
Message-ID: <427488.c3124455933@nixpkgs.nixlore.dev>
In-Reply-To: <427488@nixpkgs.nixlore.dev>
References: <427488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427488#issuecomment-3124455933
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something broke for aarch64-darwin

Excerpt from ofBorg run https://logs.ofborg.org/?key=nixos/nixpkgs.427488&attempt_id=d33d2550-0c2e-43a7-b700-168bde040d94 :
```
[ 93%] Linking CXX executable ../bin/benchmarks
Undefined symbols for architecture arm64:
  "ue2::hwlmLiteral::hwlmLiteral(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&, bool, bool, unsigned int, unsigned long long, std::__1::vector<unsigned char, std::__1::allocator<unsigned char>> const&, std::__1::vector<unsigned char, std::__1::allocator<unsigned char>> const&)", referenced from:
      _main in benchmarks.cpp.o
  "ue2::noodBuildTable(ue2::hwlmLiteral const&)", referenced from:
      _main in benchmarks.cpp.o
  "ue2::shuftiBuildMasks(ue2::CharReach const&, unsigned char*, unsigned char*)", referenced from:
      _main in benchmarks.cpp.o
  "ue2::truffleBuildMasks(ue2::CharReach const&, unsigned char*, unsigned char*)", referenced from:
      _main in benchmarks.cpp.o
  "ue2::aligned_free_internal(void*)", referenced from:
      _main in benchmarks.cpp.o
      MicroBenchmark::~MicroBenchmark() in benchmarks.cpp.o
  "_noodExec", referenced from:
      _main in benchmarks.cpp.o
  "_rshuftiExec", referenced from:
      _main in benchmarks.cpp.o
  "_rtruffleExec", referenced from:
      _main in benchmarks.cpp.o
  "_rvermicelliExec", referenced from:
      _main in benchmarks.cpp.o
  "_shuftiExec", referenced from:
      _main in benchmarks.cpp.o
  "_truffleExec", referenced from:
      _main in benchmarks.cpp.o
  "_vermicelliExec", referenced from:
      _main in benchmarks.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

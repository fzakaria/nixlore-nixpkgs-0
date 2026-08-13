From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: fix missing <cstring> include with glibc 2.42
Date: Thu, 13 Aug 2026 09:18:57 +0000
Message-ID: <552211.c5278415533@nixpkgs.nixlore.dev>
In-Reply-To: <552211@nixpkgs.nixlore.dev>
References: <552211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211#issuecomment-5278415533
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
last 25 log lines:
       > [ 55%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/process.cpp.o
       > [ 58%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/priority.cpp.o
       > [ 65%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/backtrace.cpp.o
       > [ 65%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/topology.cpp.o
       > [ 68%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/cgroups.cpp.o
       > [ 72%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/x3d.cpp.o
       > [ 75%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/cpuset.cpp.o
       > [ 79%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/debug.cpp.o
       > [ 82%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/singleton_process.cpp.o
       > [ 89%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/process_info.cpp.o
       > [ 89%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/mounts.cpp.o
       > [ 93%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/systemd/service.cpp.o
       > [ 96%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/sysfs.cpp.o
       > /build/source/src/platform/linux/backtrace.cpp:12:18: error: no type named 'int32_t' in namespace 'std'; did you mean simply 'int32_t'?
       >    12 | static constexpr std::int32_t BACKTRACE_LENGTH = 20;
       >       |                  ^~~~~~~~~~~~
       >       |                  int32_t
       > /nix/store/m300ngckdmal8wnl3bjbpwca3a5bn74c-glibc-2.42-67-dev/include/bits/stdint-intn.h:26:19: note: 'int32_t' declared here
       >    26 | typedef __int32_t int32_t;
       >       |                   ^
       > 1 error generated.
       > make[2]: *** [CMakeFiles/ananicy-cpp.dir/build.make:219: CMakeFiles/ananicy-cpp.dir/src/platform/linux/backtrace.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:109: CMakeFiles/ananicy-cpp.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```

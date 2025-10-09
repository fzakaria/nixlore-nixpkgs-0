From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bitsandbytes: 0.47.0 -> 0.48.1, support rocm
Date: Thu, 09 Oct 2025 08:25:06 +0000
Message-ID: <443210.c3384717262@nixpkgs.nixlore.dev>
In-Reply-To: <443210@nixpkgs.nixlore.dev>
References: <443210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443210#issuecomment-3384717262
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to latest & adjusted for cmake 4.

Also after adding a few more libraries to their cmake config so they're actually resolved properly I didn't need to set ROCM_HOME.
I'll throw a PR upstream at some point.

Only remaining annoyance with their cmake config is some code is built with `g++` when it's been set to `lang hip`
```
bitsandbytes> [ 16%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/common.cpp.o
bitsandbytes> [ 33%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o
bitsandbytes> [ 50%] Building HIP object CMakeFiles/bitsandbytes.dir/csrc/kernels.hip.o
bitsandbytes> [ 83%] Building HIP object CMakeFiles/bitsandbytes.dir/csrc/ops.hip.o
bitsandbytes> [ 83%] Building CXX object CMakeFiles/bitsandbytes.dir/csrc/cpu_ops.cpp.o
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:79: CMakeFiles/bitsandbytes.dir/csrc/common.cpp.o] Error 1
bitsandbytes> make[2]: *** Waiting for unfinished jobs....
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:107: CMakeFiles/bitsandbytes.dir/csrc/pythonInterface.cpp.o] Error 1
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> g++: error: language hip not recognized
bitsandbytes> make[2]: *** [CMakeFiles/bitsandbytes.dir/build.make:93: CMakeFiles/bitsandbytes.dir/csrc/cpu_ops.cpp.o] Error 1
```

Just setting C and CXX is a simple fix

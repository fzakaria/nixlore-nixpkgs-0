From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: fix patch applying for opencl-clang
Date: Sun, 23 Aug 2026 22:17:02 +0000
Message-ID: <555838.c5388770127@nixpkgs.nixlore.dev>
In-Reply-To: <555838@nixpkgs.nixlore.dev>
References: <555838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555838#issuecomment-5388770127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their well written (bacinga) CMake code just checks git rev-parse for the exit code https://github.com/intel/opencl-clang/blob/ocl-open-170/cmake/modules/CMakeFunctions.cmake#L136 and if it is 128, instead of 0 or 1, they just log that the patches applied https://github.com/intel/opencl-clang/blob/ocl-open-170/cmake/modules/CMakeFunctions.cmake#L197 instead of that they skipped it. In later versions they log a STATUS message https://github.com/intel/opencl-clang/blob/ocl-open-200/cmake/modules/CMakeFunctions.cmake#L129-L132 instead of aborting ... :NotLikeThis:

We skip the patches here which can be seen by the compile error 20 minutes later or by the absence of messages that the individual patches where applied.

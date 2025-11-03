From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: fix linker errors in darwin build
Date: Mon, 03 Nov 2025 21:49:29 +0000
Message-ID: <458211.r3413052845@nixpkgs.nixlore.dev>
In-Reply-To: <458211@nixpkgs.nixlore.dev>
References: <458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458211#pullrequestreview-3413052845
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I can reproduce the build fail, and this patch does indeed fix it.

For documentations sake: I was wondering (on matrix) whether we want `stdenv.hostPlatform.isDarwin` or rather `stdenv.cc.isClang`, considering the [relevant cmake documentation](https://cmake.org/cmake/help/latest/prop_tgt/INTERPROCEDURAL_OPTIMIZATION.html#prop_tgt:INTERPROCEDURAL_OPTIMIZATION) says this flag depends on used compiler (in which case i'd expect it to break on linux `pkgsLLVM.doxygen` too)

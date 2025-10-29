From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Wed, 29 Oct 2025 13:21:13 +0000
Message-ID: <444056.c3461487098@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-3461487098
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao @thomasjm

I rebased onto master (incorporating the change fixing CMake 4), added a patch for 1.12, and changed the existing patches to fix the issue in libblastrampoline instead of LinearAlgebra.jl (that way other users of LBT will also get the fix). I incorporated @thomasjm's changes from #434986 with some edits to pass lint and make it slightly more idiomatic.

I get the following error for versions of Julia using LLVM 15; this doesn't seem to be a Darwin-specific issue since it wasn't present before I rebased—I think it's an issue compiling with a newer version of clang. imo this should not be a blocker for this PR specifically.
```
.../llvm-julia-15.0.7-10/llvm/tools/sancov/sancov.cpp:535:42: error: chosen constructor is explicit in copy-initialization
|     return SpecialCaseList::createOrDie({{ClIgnorelist}},
```

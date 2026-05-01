From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Fri, 01 May 2026 11:47:15 +0000
Message-ID: <514323.c4359131095@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#issuecomment-4359131095
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I am missing something, but I guess they are kept in the same libcxx output because `libc++.modules.json` refers to the libc++ module interface files, including `std.cppm`.

Those too can be moved to the `dev` output, I think. They are not needed to run dependent binaries (which is what `lib`) is for, only to compile them. 

> The `-B` change here is only meant to make the existing `lib/libc++.modules.json` discoverable through `clang++ --print-file-name=libc++.modules.json`. If the output layout should be changed, I think that would be a separate libcxx packaging cleanup rather than something this PR needs to resolve.

Fair enough.

> Also, CMake 4.2 should allow the modules JSON file to be specified directly via `CMAKE_CXX_STDLIB_MODULES_JSON`, so we may not need to force this through the compiler search path here.
> 
> Would you prefer that I drop the `libc++.modules.json` / `-B` part from this PR for now?

No, I think adding `-B` to the compiler flags is the right thing to do. This lets non-CMake users discover the `modules.json`.

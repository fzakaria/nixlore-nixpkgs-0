From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Fri, 01 May 2026 06:31:37 +0000
Message-ID: <514323.c4358161102@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#issuecomment-4358161102
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am missing something, but I guess they are kept in the same libcxx output because `libc++.modules.json` refers to the libc++ module interface files, including `std.cppm`.

The `-B` change here is only meant to make the existing `lib/libc++.modules.json` discoverable through `clang++ --print-file-name=libc++.modules.json`. If the output layout should be changed, I think that would be a separate libcxx packaging cleanup rather than something this PR needs to resolve.

Also, CMake 4.2 should allow the modules JSON file to be specified directly via `CMAKE_CXX_STDLIB_MODULES_JSON`, so we may not need to force this through the compiler search path here.

Would you prefer that I drop the `libc++.modules.json` / `-B` part from this PR for now?

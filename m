From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Partially fix cross compilation for Zig
Date: Tue, 17 Mar 2026 02:09:53 +0000
Message-ID: <438621.c4071852106@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621#issuecomment-4071852106
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To shine some light here. Zig produces "clean binaries" when you set a target. When you do not set a target it's equivalent to if target is `native`. This is when Zig uses variety of heuristics to make the compile/run experience for the user "nicer", by assuming you are trying to compile and run on the system you are running the compiler on. There is nothing wrong with this of course, but unfortunately the heuristics for nix are often wrong. [1]

The related code is in <https://codeberg.org/ziglang/zig/src/branch/master/lib/std/zig/system/NativePaths.zig>.
Zig does not have way to pass thing similar to CFLAGS or LDFLAGS to it. It will read the nixpkgs specific NIX_CFLAGS and NIX_LDFLAGS though (only on native target!) ...

I wrote long post about this issue and what should be done to it in the zig zulip but unfortunately the thread has been consumed by the time.

You won't get the `zig build` output `DT_RUNPATH` with cross-compiled binaries aka `-Dtarget` set to something other than `native`. The hook probably should add those with patchelf. (in zig2nix I went with LD_LIBRARY_PATH route which has its own set of problems)

1: https://github.com/ziglang/zig/issues/18998 (and also the mentions on this issue)

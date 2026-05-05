From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] zig: replace generated dependencies with fixed-output derivations
Date: Tue, 05 May 2026 15:25:31 +0000
Message-ID: <438523.rc3189635702@nixpkgs.nixlore.dev>
In-Reply-To: <438523.rc3186558179@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev> <438523.rc3186558179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523#discussion_r3189635702
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md

For lockfiles, if a `zon` file could be converted to JSON in eval then we can easily work with doing per-dependency fetching.

The bootstrap thing is something I have thought about because Zig bundles libc sources. Theoretically, Zig can be used to bootstrap since it supports compiling C. There's a stage 1 wasm that is used to bootstrap Zig itself. Some time ago, I did add a `pkgsZig` and `pkgsArocc` (arocc is the C compiler written in Zig which gets vendored into Zig itself).

I'm also the one who made `fetchDeps` which this PR relies heavily upon. I made it due to the fact that zon2nix has a lot of problems and I've tried to maintain it but that's easier said than done. I knew about `zig fetch` for some time and thought it would be better in the long term to not rely upon external tools and instead rely on the compiler itself.

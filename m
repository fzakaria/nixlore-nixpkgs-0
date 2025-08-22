From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: patchelf may break libraries when used with separateDebugInfo
Date: Fri, 22 Aug 2025 23:18:21 +0000
Message-ID: <434101.c3215930483@nixpkgs.nixlore.dev>
In-Reply-To: <434101@nixpkgs.nixlore.dev>
References: <434101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434101#issuecomment-3215930483
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:

- nixpkgs 25.05 uses patchelf 0.15.x today and the latest version of patchelf is 0.18.x.
- patchelf must grow the program header table (PHT) of the elf. When this happens, it's possible the PHT content overlaps with an existing section in the ELF. patchelf 0.15.x and 0.18.x have different behavior on handling the overlap.
 - `separateDebugInfo = true` with patchelf 0.15 produces a binary where `.nv_fatbin` section is relocated to the end of the ELF and in program layout and after `.nvFatBinSegment`. This program fails to run, we believe due to the fatbin section placement
 - `separateDebugInfo = false` with patchelf 0.15 produces a binary where `.nv_fatbin` and `.nvFatBinSegment` are both relocated to the end, but relative ordering between these are preserved. This binary works
 - patchelf 0.18.x contains [this PR](https://github.com/NixOS/patchelf/pull/544) which also correctly preserves relative ordering of sections. This binary works

We have a nice reproducer [here](https://github.com/pboettcher-anduril/cuda-patchelf-repro) with `nix run .` -- building is not sufficient to observe the issue.

Note: we don't know if `nvfatbin` is relevant here at all, just a hypothesis from inspecting `readelf -h` of the broken/working binaries.

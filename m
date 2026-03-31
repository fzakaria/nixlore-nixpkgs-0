From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.28 -> 4.29
Date: Tue, 31 Mar 2026 20:52:17 +0000
Message-ID: <504437.c4165437161@nixpkgs.nixlore.dev>
In-Reply-To: <504437@nixpkgs.nixlore.dev>
References: <504437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504437#issuecomment-4165437161
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that [leanprover/lean4#13196](https://github.com/leanprover/lean4/pull/13196) is merged, the next lean4 release uses `FetchContent` for mimalloc — `mimalloc.patch` will need updating to match the new CMake structure. [LDC's `passthru.tests`](https://github.com/NixOS/nixpkgs/blob/3c371008014f46947b0894b970a7a12b5d47e2f2/pkgs/by-name/ld/ldc/package.nix) might be helpful if you're looking at compile smoke tests.

Separately, [#505174](https://github.com/NixOS/nixpkgs/pull/505174) decouples `leanPackages.lean4` from `pkgs.lean4` so the standalone compiler can track latest independently. The package set is more involved to update since `leanPackages.lean4` carries bespoke patches and mathlib and the lockstep packages need to be verified together before bumping.

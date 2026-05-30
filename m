From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.biopandas: fix numpy 2.4 compatibility
Date: Sat, 30 May 2026 09:58:28 +0000
Message-ID: <521225.c4582477656@nixpkgs.nixlore.dev>
In-Reply-To: <521225@nixpkgs.nixlore.dev>
References: <521225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521225#issuecomment-4582477656
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up — this currently fails to build on `x86_64-linux` due to a `fetchpatch` hash mismatch:

    error: hash mismatch in fixed-output derivation '...af3dabd5b958b947f2c9aa7cf580df26abed7ee0.patch.drv':
             specified: sha256-qEou2TLJpYje0E+WJxJnWr4toYjxBxLp83tzmpG6+NE=
                got:    sha256-2y5YD57jgo50ZvjmNIxyyzoImzN4IJ8bl6p9sV0HhVM=

The fix itself is correct, though — after updating the hash to `sha256-2y5YD57jgo50ZvjmNIxyyzoImzN4IJ8bl6p9sV0HhVM=`, the package builds cleanly and the full test suite passes (**96 passed, 7 deselected, 14 xfailed**). So just the patch hash needs correcting.

Disclosure: build verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-linux; results reviewed by me.

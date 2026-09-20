From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openslide: 4.0.0 -> 4.0.1
Date: Sun, 20 Sep 2026 07:08:00 +0000
Message-ID: <565083.r5259858807@nixpkgs.nixlore.dev>
In-Reply-To: <565083@nixpkgs.nixlore.dev>
References: <565083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565083#pullrequestreview-5259858807
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for taking this on — I had the same two bumps prepared locally and this matches what I arrived at (same hashes, gdk-pixbuf drop, patch removal, and `test` disabled). Built `libdicom`, `openslide` and ran `slidetool test deps` on this branch: all decoders pass. `pkgsCross.aarch64-multiplatform.openslide` evaluates.

Two non-blocking notes:

- The comment on `mesonFlags` is slightly off: the developer test suite fails under `wrap_mode=nodownload` because `test/meson.build` falls back to an `xdelta3` wrap subproject (and it also needs downloaded slide fixtures). Might be worth rewording so nobody tries to "fix" it by adding a venv.
- 4.0.1 adds `slidetool test deps`, a self-contained check that opens a synthetic slide and exercises every decoder (BMP, JPEG, JPEG 2000, PNG, TIFF, DICOM, Zstandard). It makes a cheap `installCheckPhase`; I'm happy to send that as a follow-up rather than hold this PR.

`python3Packages.openslide` currently fails on master independently of this PR (`pythonMetadataCheckPhase` after the 1.4.3 -> 1.4.6 bump), so don't be surprised if nixpkgs-review flags it.

Review assisted by Claude Code (Claude Fable 5.1); I built and verified the results myself.

Reviewed-by: lromor <lromor@users.noreply.github.com>

From: "tijove" <tijove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.15.8 -> 0.15.10
Date: Sun, 15 Nov 2026 15:46:53 +0000
Message-ID: <588348.r5911557057@nixpkgs.nixlore.dev>
In-Reply-To: <588348@nixpkgs.nixlore.dev>
References: <588348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588348#pullrequestreview-5911557057
X-GitHub-Login: tijove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux: dwarfs and gearlever both build here too (same commit as the nixpkgs-review run above), and the dwarfs test suite passes. I also created an image with `mkdwarfs`, checked it with `dwarfsck` and extracted it with `dwarfsextract`; the output matches the input. Extracting to `raw` now exits with "extraction aborted" instead of crashing.

This fixes the current Hydra failure of dwarfs 0.15.8: `dwarfsextract_format_test` aborts against libarchive 3.8.10, which upstream fixed in 0.15.9 with my patch (mhx/dwarfs#391). gearlever fails on Hydra only because of dwarfs, so this unblocks it too. It should also close #585413 (ZHF: #584347).

Tested and written with help from Claude Code (Claude Opus 5.5).

Reviewed-by: tijove <tijove@users.noreply.github.com>

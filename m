From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 13:54:18 +0000
Message-ID: <566223.r5401107293@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#pullrequestreview-5401107293
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approving at 8e2b533d. `pkgs.nvidia-modprobe` now throws with a pointer to `linuxPackages.nvidiaPackages.<driver>.modprobe`, and the commit message and the three README statements are fixed. I ran `verify.sh` against the new rules: with production's `modprobeVersion` mistyped as 595.104.20 the run now fails, with and without `--prefetch`; a URL that answers 503 or 429 (tested against a local server) fails instead of counting as not published; and dc_570's modprobe, which only GitHub lacks, still passes. No driver expression changed since 4c9a3f13, so my builds from then still apply. Thanks for working through all of it.

Optional, not blocking: without `--prefetch`, a URL that fails with a 503 or 429 prints FAILED and then the first five lines of its log, which are only nix's preamble, so the curl error isn't shown; grepping for `curl:|error:` as the `--prefetch` branch does would show it.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>

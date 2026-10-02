From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Fri, 02 Oct 2026 13:53:12 +0000
Message-ID: <566223.c5953913157@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5953913157
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the per-URL checks do catch the case they're for. As a negative control I pointed the NVIDIA URL of the 595.104.02 open sources at the 595.45.04 tarball: an ordinary build of that source stayed green (it only tried GitHub), while `verify.sh --path production.passthru.open` reported `HASH MISMATCH` for the NVIDIA URL and exited 1. Three things I noticed while running it at 04cb3cf:

1. **A URL that doesn't exist fails the whole run.** `verify.sh --path passthru.open,passthru.modprobe` ends with

   ```
   58/60 URL(s) matched their declared hash, 2 failed: dc_570-passthru-modprobe-x86_64-u0 vulkan_beta-passthru-open-x86_64-u1
   ```

   Those are the two 404s from my review (`nvidia-modprobe` has no `570.172.08` tag, and NVIDIA doesn't serve `NVIDIA-kernel-module-source-595.44.09`). A full run includes both checks, so it can't exit 0 on this tree. It will also happen on bumps: GitHub gets new releases later than NVIDIA's servers, which is the reason for this PR, so a fresh version can still be a 404 on GitHub. `--prefetch` is affected too: for `dc_570.passthru.modprobe` it prints the NVIDIA hash, which equals the declared one, then reports `1 hash(es) obtained, 1 failed` and exits 1.

2. **libnvidia-container's nvidia-modprobe isn't checked.** It uses the `src` of `linuxPackages.nvidiaPackages.stable.modprobe.override { … }` with version 550.54.14, so it has both URLs as well. But it lives outside `linuxPackages.nvidiaPackages`, and `--list` has no entry for it. Both URLs matched when I checked them separately for the review, but the script won't see a later bump there.

3. **The versioned `name` from my review covers the case where nobody runs the script.** The open, modprobe, settings and persistenced sources are all still named `source`. I gave `production.open` beta's open hash, as if the version had been bumped and the hash forgotten. With beta's source already in the store, the build was green with no download and returned the 595.45.04 tree (`NVIDIA_VERSION = 595.45.04` in `version.mk`). This time I also tried the actual change: with `name = "${repo}-${tag}";` added to `fetchFromGithubOrNvidia`, the same mistake fails with `hash mismatch … got: sha256-fUUc…`, so the accident @Kiskae described is caught by an ordinary build. With the correct hash the source still matches, and `production.modprobe` and `libnvidia-container` still build with the change.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

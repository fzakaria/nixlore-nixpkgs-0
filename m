From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 30 Sep 2026 13:14:33 +0000
Message-ID: <566223.r5366669005@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#pullrequestreview-5366669005
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the new hashes by forcing a download from each URL separately. For every open-module and `nvidia-modprobe` source at bd9d573, I built two copies of its fixed-output derivation that differ only in `name`, so no existing store path or cache entry can stand in, and in `urls`: GitHub only, then NVIDIA only. A copy builds only if that URL's content, after `postFetch`, matches the declared hash.

| source | versions | GitHub only | NVIDIA only |
|---|---|---|---|
| open kernel modules | 535.288.01, 570.172.08, 580.178.04, 590.48.01, 595.45.04, 595.104.02, 615.71.09 | ok | ok |
| open kernel modules | 595.44.09 (`vulkan_beta`) | ok | 404 |
| `nvidia-modprobe` | 340.108, 390.157, 470.256.02, 535.288.01, 580.178.04, 590.48.01, 595.45.04, 595.104.02, 615.71.09, and 550.54.14 for `libnvidia-container` | ok | ok |
| `nvidia-modprobe` | 570.172.08 (`dc_570`) | 404 | ok |

All 36 builds whose URL exists passed, each after its own download, so every hash in this PR matches every archive that exists. Neither host has everything: NVIDIA doesn't serve `NVIDIA-kernel-module-source-595.44.09`, and the `nvidia-modprobe` repository has no `570.172.08` tag, so `dc_570` gets it only through the fallback (the full two-URL derivation falls through to NVIDIA after the 404, without retrying).

Against the merge base (90445a1), `linuxPackages.nvidiaPackages.production.open` (595.104.02, kernel 6.18.53) and the `beta` and `vulkan_beta` open modules on `linuxPackages_latest` (kernel 7.2.7) differ only in `src`, and the new source trees are the old ones without `.github/`. NVIDIA's tarballs don't include `.github`, and older ones such as 535.288.01 ship a `CHANGELOG.md` that GitHub's archive lacks, which is what the `postFetch` strips. So the `beta_open`/`vulkan_beta_open` failures in the nixpkgs-review above don't come from this change.

On @Kiskae's concern about hashes: the silent case is a stale hash on a source named `source`. As a test, I gave the production source the beta source's hash. With `name = "source"` it built without downloading anything and returned the existing beta tree (`NVIDIA_VERSION = 595.45.04` in `version.mk`); with `name = "open-gpu-kernel-modules-595.104.02"` the same mistake failed with `hash mismatch … got: sha256-fUUc…`. A versioned `name` in `fetchFromGithubOrNvidia`, e.g. `"${repo}-${tag}"`, would turn a forgotten hash bump into a build failure whatever the `postFetch` does. (Tested by overriding `name` on that one source, not as a change to the helper.)

Separately, the second commit removes the top-level `nvidia-modprobe` without an entry in `pkgs/top-level/aliases.nix`, so a config that uses it now fails with `error: attribute 'nvidia-modprobe' missing`. A `throw` pointing to `linuxPackages.nvidiaPackages.<driver>.modprobe` would tell people where it went.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

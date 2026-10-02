From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Fri, 02 Oct 2026 18:03:25 +0000
Message-ID: <566223.c5958312522@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5958312522
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, the new checks do catch a forgotten hash in the packages that own it. With beta's hashes on production and beta's sources already in the store, `nvidia-modprobe` and `nvidia-settings` fail in `versionCheckPhase`, and the open module fails in `installCheckPhase` once it is built. They also pass on everything else I built: modprobe and persistenced of all twelve drivers, settings of production, 535, 470, 390 and 340, and the driver and kernel module checks of 595, 535, 470 and 390.

What they miss is a package that builds from the same `src` without owning the hash. `nvidia_x11.settings.libXNVCtrl` has no check of its own: I called `mkDriver` with production's arguments but beta's `settingsSha256`, and `nvidia-settings` fails, but `libXNVCtrl-595.104.02` builds green from the 595.45.04 tree. `nvidia-settings` is unfree, so Hydra never runs its check, while libXNVCtrl is free and used by mangohud, nvfancontrol and others, so Hydra builds it. The old source is on cache.nixos.org, so after a bump with `settingsSha256` left behind Hydra would ship libXNVCtrl from the old tree, and only people who build `nvidia-settings` themselves would see the failure. From the code, libnvidia-container's copy of nvidia-modprobe is the same case: it takes only the `src` of `stable.modprobe.override { … }`.

With `name = "${repo}-${tag}";` added to `fetchFromGithubOrNvidia` at ba1087c, the same stale libXNVCtrl fails at fetch with `hash mismatch`. The name covers every consumer of these sources and doesn't conflict with the new checks, so both could stay.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 00:36:25 +0000
Message-ID: <566223.c5963689553@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5963689553
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At e8585a6 the driver's `installCheckPhase` can no longer fail. `linuxPackages.nvidiaPackages.production.overrideAttrs { version = "999.0.0"; }`, which still unpacks the 595.104.02 archive, failed at ba1087c on the `NV_VERSION_STRING` grep, but builds green at e8585a6. stdenv sets [`shopt -s nullglob`](https://github.com/NixOS/nixpkgs/blob/90445a1e6987cd50bc4b56153bb170d0b09d913b/pkgs/stdenv/generic/setup.sh#L597), so when no library is named after `$version` the glob expands to nothing, and `ls` lists the build directory and exits 0. A probe added to that build's `preInstallCheck` shows exactly this.

A forgotten `sha256_64bit` already fails at fetch, because the `.run` keeps its versioned file name: production's arguments with beta's version give `hash mismatch` for `NVIDIA-Linux-x86_64-595.45.04.run`. So the driver may not need a check of its own. If you keep one, a count can fail: with the `if` line changed to `if ! { set -- "$out"/lib/*.so."$version"; [ $# -gt 0 ]; }; then`, the 999.0.0 build fails with your message and production passes, and the count finds at least one library in every 595, 535, 470, 390 and 340 driver output I have, 340's 32-bit libs included. `compgen -G` wouldn't work there, as stdenv's bash has no `compgen`.

The commit message also still says that the driver's sources are checked for `NV_VERSION_STRING` and that `meta.mainProgram` is set to `nvidia-smi`; e8585a6 does neither. If you keep the check, the comment above it in `generic.nix` needs rewording too: it says the check catches an archive that would otherwise be reused from the store, which the fetch already prevents.

The libXNVCtrl case from [my previous comment](https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5958312522) is unchanged at e8585a6: with production's arguments and beta's `settingsSha256`, `libXNVCtrl-595.104.02` is the same derivation as at ba1087c and still builds from the 595.45.04 tree without any check failing. Would you consider the versioned `name` for these sources, or would you prefer another way to cover libXNVCtrl?

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

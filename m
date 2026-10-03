From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Sat, 03 Oct 2026 11:38:13 +0000
Message-ID: <566223.c5968791676@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5968791676
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I rebuilt 4c9a3f13. The 999.0.0 driver now fails, the `libsOnly` one too, and production, beta and legacy 535, 470, 390 and 340 (with 340's `lib32`) pass the counted check. libXNVCtrl with beta's `settingsSha256` fails with the message you quoted, and the libXNVCtrl of every branch that ships nvidia-settings, 340.108 through 615.71.09, builds with the new `checkPhase`. That covers what I was after with the versioned `name`.

A correction to my last comment: the fetch rules out reusing a stale driver archive only when the URL's file name carries the version. With a custom `url` whose file name doesn't, such as `https://example.invalid/nvidia.run`, bumping production's `version` to 595.45.04 reuses the stored 595.104.02 archive without a download, and only your check fails ("no library is named after version 595.45.04"). So the comment in `generic.nix` is right as it is.

A few small things are left, none of them blocking:

1. As in my first review, `nvidia-modprobe` has no entry in `pkgs/top-level/aliases.nix`, so `pkgs.nvidia-modprobe` fails with `attribute 'nvidia-modprobe' missing`. A `throw` pointing to `linuxPackages.nvidiaPackages.<driver>.modprobe` would tell people where it went.
2. The message of 4c9a3f13 lists every version check except libXNVCtrl's `checkPhase`.
3. Three statements in the README don't match the code:
   - Of the four hashes, only `modprobeSha256` enables its component. fabricmanager also needs `useFabricmanager = true` (it defaults to `false`; the `dc_*` entries set it), and nvidia-settings and nvidia-persistenced are on by default, with their hashes required unless turned off, as the README says further down.
   - The helper script doesn't pick the working URL; it checks every URL of a source on its own.
   - A build on x86_64 does check `sha256_32bit` for drivers older than 391: their `lib32` is the i686 build of the `Linux-x86` archive, and the NixOS module puts it in `extraPackages32`, so a system with `hardware.graphics.enable32Bit` fetches it.
4. `verify.sh` passes a source none of whose URLs exist, though then it can't be one host publishing later: with production's `modprobeVersion` mistyped as 595.104.20, both URLs return 404, and the run prints "0/2 URL(s) matched their declared hash, 2 URL(s) not published" and exits 0. Also, `curl --fail` prints `curl: (22)` for any status from 400 up, so a 503, or a 429 from rate limiting, counts as not published too. Both hosts answer 404 for a release that doesn't exist, so treating only a 404 as not published would keep the others failures.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

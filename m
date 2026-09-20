From: "AIBlizzard" <AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hermes: init at 0.6.0
Date: Sun, 20 Sep 2026 10:21:21 +0000
Message-ID: <561261.c5749199420@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261#issuecomment-5749199420
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RossSmyth — a thorough status update, because the PR has changed significantly since my last note.

**What changed since the last comment**

1. **Renamed `apollo` → `hermes`** to match the upstream project name (`MrOz59/Hermes`), so `nix-env -iA hermes`, `services.hermes`, the systemd unit name and the shipped `.desktop` files all line up. This required a small `postPatch` change: v0.6.0's CMake sets `VERSION` on the `sunshine` target, which would install `sunshine-0.6.0` and break the packaged `.desktop` file and `SUNSHINE_EXECUTABLE_PATH`; the target is now renamed to `hermes` so the binary is `bin/hermes`.
2. **Added `hermes-kms` 0.4.0** — the DRM/KMS virtual display driver (zero-copy DMA-BUF scanout capture, EVDI alternative; the Linux equivalent of the SudoVDA driver on Windows). It is registered like `evdi` (kernel module in `linux-kernels.nix`, plus a top-level `pkgs.hermes-kms` alias) and `services.hermes` can install + load it via `services.hermes.hermesKms.enable = true`. It is marked `broken` on kernels older than 6.6, matching upstream's CI targets.
3. **CI is fully green** on the latest commit: lint (parse/treefmt/commits/nixpkgs-vet), eval and build on x86_64-linux, aarch64-linux and the aarch64-darwin runner, plus the OfBorg package builds.

**On the darwin builds you noticed:** the green `Build / aarch64-darwin: shell` job in nixpkgs CI (which has been green for every commit of this PR, including the 0.6.0 bump) only builds the *nixpkgs repository's own devShell* on an aarch64-darwin runner — it does not build this package. The package itself is Linux-only (`meta.platforms = [ "x86_64-linux" "aarch64-linux" ]`), exactly the same declaration as the reference `sunshine` package, so OfBorg only builds and tests it on the linux platforms. No hermes package was ever built for darwin, and none is required — the `aarch64-darwin` checkbox in the PR template therefore stays unchecked.

Verification on x86_64-linux: `hermes` 0.6.0 builds, `bin/hermes` runs (`--version`/`--help`), the `hermes-kms` kernel module builds against `linuxPackages_latest`, the `hermes-cuda` variant builds with `allowUnfree`, and the NixOS module test passes in a KVM VM (aarch64: marked `broken` there like the `sunshine` test, since the X11 VM outlasts the boot timeout on KVM-less CI workers — an infra limitation, not a package issue).

Happy to answer any questions or make further changes — thank you for taking the time.

From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Fri, 17 Apr 2026 22:10:22 +0000
Message-ID: <507531.c4271608960@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4271608960
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running a daily scan of `nixpkgs-25.11-darwin` stable + `nixpkgs-unstable` to track which Hydra-built packages this bug reached: [`ak2k/nix-507531-scope`](https://github.com/ak2k/nix-507531-scope).  Hope it's useful for confirming whether you're hitting the same issue.

Full list: [REPORT.md#affected-packages](https://github.com/ak2k/nix-507531-scope/blob/main/REPORT.md#affected-packages).

The scanner surfaces three tiers: direct, load-time transitive, and build-time dependent (the `direnv` case in this issue — `nativeCheckInputs = [ fish ]` runs `fish ./test/direnv-test.fish` in `checkPhase`, fish SIGKILLs, direnv fails to build). Beyond `fish`, today's direct-failure list includes `swift`, `swift-lib`, `ffmpeg`, `libtorch`, `Agda`, `tailwindcss_4`, `httptoolkit`, `esy`, `avalonia-ilspy`, `teams-for-linux`, and a few others. Load-time-transitive (binaries that link a failing dylib and fail at process start) currently adds ~30 packages, all via `ffmpeg-8.0-lib`'s `libav*` dylibs — `opencv`, `mpd`, `moonlight-qt`, `scrcpy`, `harvid`, and more. Build-time-dependent (via `direnv`-style build-input edges) currently covers `direnv`, `fish-lsp`, `kitty`, `bat-extras`, `haskellPackages.agda2hs`, `oh-my-fish`, and `rimgo`. 

The list is a _lower bound_. The bug is state-dependent — it fires when the Hydra worker building an output had sibling or self outputs in its store, forcing `scratchPath != finalPath` in `registerOutputs`. Packages with that structural setup (multi-output, binaries embedding `$out` or sibling refs — `zsh`, `git`, `bash`, `curl`, `fish`, …) are at risk even if they aren't in the current list.

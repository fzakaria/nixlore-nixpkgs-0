From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxhash: 0.8.3 -> 0.8.4
Date: Wed, 21 Oct 2026 12:22:36 +0000
Message-ID: <573820.c6315791677@nixpkgs.nixlore.dev>
In-Reply-To: <573820@nixpkgs.nixlore.dev>
References: <573820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573820#issuecomment-6315791677
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this on x86_64-linux (Nix on Ubuntu/WSL) from the PR head `ad4ffcb8b`, on the PR's own base (staging). `nix-build -A xxhash` succeeds with the new hash and `xxhsum --version` prints `0.8.4`.

The list of installed files is the same as 0.8.3's (built from a separate nixpkgs checkout) except for the library file name (`libxxhash.so.0.8.3` -> `libxxhash.so.0.8.4`); the SONAME stays `libxxhash.so.0` in both. With `cmakeDir = "../build/cmake"` the CMake files (`xxHashConfig.cmake`, `xxHashConfigVersion.cmake`, `xxHashTargets.cmake`, `xxHashTargets-release.cmake`) and `libxxhash.pc` are still installed.

I also built seven packages that I picked as likely xxhash users, against the PR head, all exit 0: `rsync`, `ccache`, `erofs-utils` and `partclone` (their binaries link `libxxhash`, and their closure contains the new `xxhash-0.8.4`), plus `dwz`, `debugedit` and `duperemove` (their binaries do not link `libxxhash`, and `xxhash-0.8.4` is not in their runtime closure). I only built them; I did not run their test suites or run nixpkgs-review, and I tested only x86_64-linux.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). The builds and the file comparison above were run locally by me and I'm accountable for the claims in it.

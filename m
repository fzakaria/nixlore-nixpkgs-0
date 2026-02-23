From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uutils-{hostname, login, tar, procps, acl, util-linux}: use workspace
Date: Mon, 23 Feb 2026 22:25:20 +0000
Message-ID: <491641.r3843839989@nixpkgs.nixlore.dev>
In-Reply-To: <491641@nixpkgs.nixlore.dev>
References: <491641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491641#pullrequestreview-3843839989
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```console
uutils-hostname> warning: output filename collision at /nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source/target/aarch64-apple-darwin/release/hostname
uutils-hostname>   |
uutils-hostname>   = note: the bin target `hostname` in package `uu_hostname v0.0.1 (/nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source/src/uu/hostname)` has the same output filename as the bin target `hostname` in package `hostname v0.0.1 (/nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source)`
uutils-hostname>   = note: this may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>
uutils-hostname>   = help: consider changing their names to be unique or compiling them separately
uutils-hostname> warning: output filename collision at /nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source/target/aarch64-apple-darwin/release/hostname.dSYM
uutils-hostname>   |
uutils-hostname>   = note: the bin target `hostname` in package `uu_hostname v0.0.1 (/nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source/src/uu/hostname)` has the same output filename as the bin target `hostname` in package `hostname v0.0.1 (/nix/var/nix/builds/nix-build-uutils-hostname-0-unstable-2026-02-10.drv-0/b/source)`
uutils-hostname>   = note: this may become a hard error in the future; see <https://github.com/rust-lang/cargo/issues/6313>
uutils-hostname>   = help: consider changing their names to be unique or compiling them separately
```
Can you reproduce this?
```console
[nix-shell:~/.cache/nixpkgs-review/pr-491641-4]$ ls ./results/uutils-hostname-aarch64-darwin/bin
hostname
```
there is only one binary in here. all other derivations have multiple binaries in `$out/bin`

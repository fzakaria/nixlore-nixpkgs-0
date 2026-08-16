From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strace: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 06:31:05 +0000
Message-ID: <551454.r4945591915@nixpkgs.nixlore.dev>
In-Reply-To: <551454@nixpkgs.nixlore.dev>
References: <551454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551454#pullrequestreview-4945591915
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on a `x86_64-linux` machine, after rebasing [the branch](https://github.com/NixOS/nixpkgs/pull/551454/commits/00cfdeeb2428ca4d3fb9731331844d97b60d164f) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0e251e24a4f24e036a084b6b4b2d2491af4167f4):

- [x] `nixosTests.{brscan5,rtkit}` build/pass (both employ `strace`)
- [x] `{pkgs,pkgsMusl,pkgsStatic,pkgsCross.aarch64-multiplatform}.strace` build
- [x] `{pkgs,pkgsMusl,pkgsStatic}.strace` generate plausible output when tested with `strace --trace=%file head -c 10 /dev/urandom`
- [x] `{pkgs,pkgsMusl,pkgsStatic}.strace` generate plausible output (as far as I can judge) when tested with `echo . . . . | strace -ff --output=/tmp/strace.log -ttt xargs -n1 -P4 true ; strace-log-merge /tmp/strace.log`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>

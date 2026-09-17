From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Thu, 17 Sep 2026 19:51:22 +0000
Message-ID: <563394.c5720303786@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#issuecomment-5720303786
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> before `strictDeps`, `bash` was always in `HOST_PATH` 

This is nitpicking on an implementation detail, but just in case anyone uses this as a reference: without `strictDeps`, if no explicit choice is made via the `--build` or `--host` argument to `patchShebangs`, [`PATH` will always be used and `HOST_PATH` plays no role](https://github.com/NixOS/nixpkgs/blob/e2dba027dddb3080d3ff3c97270198bca5dcc17e/pkgs/build-support/setup-hooks/patch-shebangs.sh#L81-L87). And [`bash` is on the path by default via `initialPath`](https://github.com/NixOS/nixpkgs/commits/master/pkgs/stdenv/generic/common-path.nix).

The result is the same though, the `patchShebangs` function finds no appropriate substitution for the shebang.

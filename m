From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Wed, 14 Jan 2026 11:07:50 +0000
Message-ID: <467817.r3660100428@nixpkgs.nixlore.dev>
In-Reply-To: <467817@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#pullrequestreview-3660100428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention of this PR is good and it is mostly well written, but I too encountered the issue quoted below, and https://github.com/NixOS/nixpkgs/pull/473299 didn't fix it.

> I think this is the change that broke cross-compiling the linux kernel for (e.g.) armv7 targets. Due to `ubootTools` being used in `nativeBuildInputs` of the kernel derivation, one can reproduce the failure with `nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.pkgsBuildHost.ubootTools` and notice some python bcrypt dependency fails to build. That ends up being because of [this line](https://github.com/NixOS/nixpkgs/blob/bc79037174b04aee1bf7580d01201c5a194aebf9/pkgs/misc/uboot/default.nix#L213), which pulls in `pyopenssl` (depends on failing bcrypt). I'm not sure exactly on how this can best be resolved. Is it the fault of this change? Is it being done incorrectly on the `ubootTools` side?

@DavHau Could you share a `nix build` command that reproduces the issue you encountered? I can share a command that fails now:

```sh
nix build -Lf. pkgsCross.armv7l-hf-multiplatform.buildPackages.python3.pkgs.bcrypt
```

Per my review comment below, I open the following:

- https://github.com/NixOS/nixpkgs/pull/480005

~~EDIT: But it is not fully functional. See comments within.~~ It is functional now.

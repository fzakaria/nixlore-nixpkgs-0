From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-rust: fix cross build for all `setuptools-rust` based packages
Date: Sat, 10 Jan 2026 03:39:04 +0000
Message-ID: <467817.c3731773060@nixpkgs.nixlore.dev>
In-Reply-To: <467817@nixpkgs.nixlore.dev>
References: <467817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467817#issuecomment-3731773060
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the change that broke cross-compiling the linux kernel for (e.g.) armv7 targets. Due to `ubootTools` being used in `nativeBuildInputs` of the kernel derivation, one can reproduce the failure with `nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.pkgsBuildHost.ubootTools` and notice some python bcrypt dependency fails to build. That ends up being because of [this line](https://github.com/NixOS/nixpkgs/blob/bc79037174b04aee1bf7580d01201c5a194aebf9/pkgs/misc/uboot/default.nix#L213), which pulls in `pyopenssl` (depends on failing bcrypt). I'm not sure exactly on how this can best be resolved. Is it the fault of this change? Is it being done incorrectly on the `ubootTools` side?

From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc, cdimgtools, docutils and other packages using fetchFromRepoOrCz cannot download sources from the UK
Date: Wed, 24 Sep 2025 02:42:46 +0000
Message-ID: <444342.c3326232627@nixpkgs.nixlore.dev>
In-Reply-To: <444342@nixpkgs.nixlore.dev>
References: <444342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444342#issuecomment-3326232627
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `docutils` is a Python package, its source is available on PyPI (https://pypi.org/project/docutils/0.21.2/#files). The official website for `docutils` uses `svn` and only lists `repo.or.cz` as a mirror for git access (https://docutils.sourceforge.io/docs/dev/repository.html).

Sourceforge also has the code (https://sourceforge.net/projects/docutils/files/docutils/).

The derivation for `docutils` in `nixpkgs` (https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/python-modules/docutils/default.nix#L11) has some comments about not being able to use `fetchgit`.

> Note: this package is used to build LLVM’s documentation, which is part of the Darwin stdenv. It cannot use `fetchgit` because that would pull curl into the bootstrap, which is disallowed.

Maybe another source could be used, maybe not; it all depends on if the source fetcher affects the comment above.

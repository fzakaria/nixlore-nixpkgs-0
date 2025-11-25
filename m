From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Tue, 25 Nov 2025 14:11:18 +0000
Message-ID: <461884.c3575850288@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3575850288
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the source in nixpkgs, this line
> 
> [nixpkgs/pkgs/build-support/writers/scripts.nix](https://github.com/NixOS/nixpkgs/blob/dc55488e60c02e9125ea9f42e32235ff55b2f435/pkgs/build-support/writers/scripts.nix#L1202)
> 
> Line 1202 in [dc55488](/NixOS/nixpkgs/commit/dc55488e60c02e9125ea9f42e32235ff55b2f435)
>  if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then 
> 
> looks suspicious to me. Wouldn't that always be true? To me this reads like if something is not this or not that. Likely not the reason for this bug, but strange none the less.
> 
> Introduced here: [f6e0ee5](https://github.com/NixOS/nixpkgs/commit/f6e0ee5545889996bf926bd6c726084b72aca22e) - sadly the commit comment doesn't make clear to my why this change was done.

As a passer-by, just the short info that this line is indeed correct: It excludes [PyPy](https://pypy.org/) thus executing the code only for CPython. Probably because PyPy is broken as mentioned in a referenced issue further down. This commit also removes all the PyPy-based tests.

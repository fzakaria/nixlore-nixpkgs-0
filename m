From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pythonMetadataCheckHook: add pythonMetadataCheckName escape-hatch
Date: Mon, 27 Jul 2026 14:23:10 +0000
Message-ID: <546295.c5092545690@nixpkgs.nixlore.dev>
In-Reply-To: <546295@nixpkgs.nixlore.dev>
References: <546295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546295#issuecomment-5092545690
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * to handle pypi and package name mismatches
> 
> Explain. The package name should always match the name on PyPI.

TIL

> > * e.g. `*-cuda` or `*-rocm` pname variants
> 
> That's not a good idea in the Python package set and should be handled via `.override`. I don't see a need to change the pname.

First few examples I found with grep: 

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/pkgs/development/python-modules/paddlepaddle/default.nix#L30

https://github.com/NixOS/nixpkgs/blob/624af665418d3c65d544145b4d34ad696439570e/pkgs/development/python-modules/tensorflow/bin.nix#L56

This idea is not limited to cuda or rocm, but can be about any kind of variant the maintainer want to be able to tell apart by pname and not just input hash.
It is not very common in python3Packages however.

> > * to help spot debug, test and intermediate builds that should not get propagated (i.e. gradio.sans-reverse-dependencies)
> 
> What's wrong with dontCheckPythonMetadata there?

Increased roundstrip times during testing, I prefer things fail early.

----

If `pname` == `pyproject.toml::project.name` is indeed an invariant you want to enforce for `python3Packages` then consider closing this.

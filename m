From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 08 Aug 2026 11:41:03 +0000
Message-ID: <542206.c5225943020@nixpkgs.nixlore.dev>
In-Reply-To: <542206@nixpkgs.nixlore.dev>
References: <542206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-5225943020
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have been having another build failure now:
>
> ```
> Executing pythonImportsCheckPhase
> Running phase: pythonMetadataCheckPhase
> Executing pythonMetadataCheckPhase
> Traceback (most recent call last):
>   File "/nix/store/zm1bfv9agv7v007kn3cylf8hjd2wbkrb-python3-3.12.13/lib/python3.12/importlib/metadata/__init__.py", line 397, in from_name
>     return next(cls.discover(name=name))
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> StopIteration
> 
> During handling of the above exception, another exception occurred:
> 
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
>   File "/nix/store/zm1bfv9agv7v007kn3cylf8hjd2wbkrb-python3-3.12.13/lib/python3.12/importlib/metadata/__init__.py", line 889, in version
>     return distribution(distribution_name).version
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/zm1bfv9agv7v007kn3cylf8hjd2wbkrb-python3-3.12.13/lib/python3.12/importlib/metadata/__init__.py", line 862, in distribution
>     return Distribution.from_name(distribution_name)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/zm1bfv9agv7v007kn3cylf8hjd2wbkrb-python3-3.12.13/lib/python3.12/importlib/metadata/__init__.py", line 399, in from_name
>     raise PackageNotFoundError(name)
> importlib.metadata.PackageNotFoundError: No package metadata was found for ceph-common
> error: Cannot build '/nix/store/lbz92sds057wl9as1ycp8lvbgc6vhmal-python3.12-ceph-common-20.2.2.drv'.
> ```
>
> (ceph-common being a dependancy on CEPH).
>
> See also [#546708](https://github.com/NixOS/nixpkgs/issues/546708) and [#545533](https://github.com/NixOS/nixpkgs/issues/545533) with the same suggested fix of changing the pname to the package name, but that is already the case here.
>
> The check has been introduced in [006c793](https://github.com/NixOS/nixpkgs/commit/006c7936a2e92017d4d7812baeeb9f0dea1fc8f8) on the 2026-07-09, 20 days ago
>
> I don’t know if I should make a separate issue or keep it here (given it is obviously a separate issue). I’ve been using the overrideAttrs to fix the build failure until a fix is merged upstream.
>
> Ah! pname is supposed to be ceph (which is... confusing. Is using the pname for anything but as a key in the store a good idea?)
>
> And it complain the version metadata is invalid too.

Any overlay or quickfix for this?

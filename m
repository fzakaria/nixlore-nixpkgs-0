From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Sat, 25 Jul 2026 21:44:59 +0000
Message-ID: <543307.rc3651106831@nixpkgs.nixlore.dev>
In-Reply-To: <543307.r4780260429@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.r4780260429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3651106831
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jpegxl-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  packaging,
> +  pillow,
> +  numpy,
> +  py3exiv2,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pillow-jpegxl-plugin";

https://discourse.nixos.org/t/bypassing-pythonmetadatacheckphase/79150
This should be `"pillow-jxl-plugin"` for `pythonMetadataCheckPhase`. Right now it fails with:
```
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Traceback (most recent call last):
       >   File "/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py", line 407, in from_name
       >     return next(iter(cls.discover(name=name)))
       > StopIteration
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     from importlib.metadata import version; import sys; print(version(sys.argv[1]))
       >                                                               ~~~~~~~^^^^^^^^^^^^^
       >   File "/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py", line 987, in version
       >     return distribution(distribution_name).version
       >            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py", line 960, in distribution
       >     return Distribution.from_name(distribution_name)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py", line 409, in from_name
       >     raise PackageNotFoundError(name)
       > importlib.metadata.PackageNotFoundError: No package metadata was found for pillow-jpegxl-plugin
```
Also rename the package probably.
See https://github.com/NixOS/nixpkgs/pull/532778.

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nglview: fix build
Date: Wed, 25 Mar 2026 10:16:30 +0000
Message-ID: <502634.rc2987187439@nixpkgs.nixlore.dev>
In-Reply-To: <502634.rc2983119751@nixpkgs.nixlore.dev>
References: <502634@nixpkgs.nixlore.dev> <502634.rc2983119751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502634#discussion_r2987187439
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
> @@ -18,32 +17,23 @@
> [...]
> -    owner = "nglviewer";
> -    repo = "nglview";
> -    tag = "v${version}";
> -    hash = "sha256-Dacsg3+asY0THJ5qrM7+IZCnc2rhCOrbOfN7Xai63Ac=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-LAz/LFseKgpy4zkwh85ErgMIUkxapflTV4EtPtvCboM=";
>    };

[Hydra](https://hydra.nixos.org/build/324600929) states the build failure:
```
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
Traceback (most recent call last):
  File "/nix/store/iz5vbc8jzsangl0xcc0hwhb22andzpsd-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
    ~~~~^^
  File "/nix/store/iz5vbc8jzsangl0xcc0hwhb22andzpsd-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iz5vbc8jzsangl0xcc0hwhb22andzpsd-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/i3kmg2dsjgxn8ff1ng3vmn0pslk9sjgz-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i3kmg2dsjgxn8ff1ng3vmn0pslk9sjgz-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/i3kmg2dsjgxn8ff1ng3vmn0pslk9sjgz-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 31, in <module>
AssertionError: index.js not found in /nix/var/nix/builds/nix-12280-22258873/source/nglview/nbextension. Make sure to build the frontend assets and install the JupyterLab extension.

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel
```
> Since no corresponding issue has been opened, I honestly don’t think it’s fair to blame me for not knowing about it.

No one is blaming you here. In general, it is not necessary to open an issue before opening a PR with a fix. @sheepforce has requested your review to get your technical input on the PR, which notified you.

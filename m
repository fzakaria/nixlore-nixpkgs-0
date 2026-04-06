From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.33.2 -> 2.34.24
Date: Mon, 06 Apr 2026 03:41:02 +0000
Message-ID: <501614.rc3037824086@nixpkgs.nixlore.dev>
In-Reply-To: <501614.rc3037540997@nixpkgs.nixlore.dev>
References: <501614@nixpkgs.nixlore.dev> <501614.rc3037540997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501614#discussion_r3037824086
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -54,28 +54,29 @@ let
> [...]
>      repo = "aws-cli";
>      tag = version;
> -    hash = "sha256-dAtcYDdrZASrwBjQfnZ4DUR4F5WhY59/UX92QcILavs=";
> +    hash = "sha256-PDoztQYKfH6FjdSyMQGsT8No3LB56naQ/AxTPN/dslQ=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \

I think because of [this bit](https://github.com/aws/aws-cli/blob/c38aab8189c8483c220af2e83e18e2b360194c31/configure.ac#L48) that reads version constraints from `pyproject.toml` and reads them at configure time. I think `pythonRelaxDeps` operates on the wheel, which would be too late?

Anecdotally, I tried `pythonRelaxDeps` anyway and it threw
```
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/build/source/./backends/build_system/__main__.py", line 127, in <module>
    main()
    ~~~~^^
  File "/build/source/./backends/build_system/__main__.py", line 123, in main
    parsed_args.func(parsed_args)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/build/source/./backends/build_system/__main__.py", line 51, in validate
    validate_env(parsed_args.artifact)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/./backends/build_system/validate_env.py", line 39, in validate_env
    raise UnmetDependenciesException(unmet_deps, in_venv)
utils.UnmetDependenciesException: Environment requires following Python dependencies:

docutils (required: ('>=0.10', '<0.20')) (version installed: 0.21.2)
ruamel.yaml (required: ('>=0.15.0', '<=0.17.21')) (version installed: 0.18.16)
ruamel.yaml.clib (required: ('>=0.2.0', '<=0.2.12')) (version installed: 0.2.14)
distro (required: ('>=1.5.0', '<1.9.0')) (version installed: 1.9.0)
awscrt (required: ('==0.29.1',)) (version installed: 0.31.1)

We recommend using --with-download-deps flag to automatically create a virtualenv and download the dependencies.

If you want to manage the dependencies yourself instead, run the following pip command:
/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python -m pip install --prefer-binary 'docutils>=0.10,<0.20' 'ruamel.yaml>=0.15.0,<=0.17.21' 'ruamel.yaml.clib>=0.2.0,<=0.2.12' 'distro>=1.5.0,<1.9.0' awscrt==0.29.1

We noticed you are not in a virtualenv.
If not using --with-download-deps we highly recommend using a virtualenv to prevent dependencies from being installed into your global Python environment.

configure: error: "Python dependencies not met."
```
which seems to confirm that.

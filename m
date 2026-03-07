From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 16:44:06 +0000
Message-ID: <493089.rc2900051023@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2899899015@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2899899015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2900051023
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    grpclib
> +    invoke
> +    ipython
> +    mypy-protobuf
> +    ruff
> +    synchronicity
> +  ]
> +  ++ synchronicity.optional-dependencies.compile;

These are for generating Python code from protocol buffer definitions (`inv protoc`) and for generating correct typing stubs for synchronicity-wrapped code (`inv type-stubs`). `ipython` is here because even though it's not an "official" dependency (it's not anywhere in `pyproject.toml`), there's an experimental module within `modal` that imports it, so without it we cannot generate typing stubs:
```
       >   File "/nix/store/6wvdjsgszrgznzfzl0bczqsi4z6nd8mh-python3.13-invoke-2.2.1/lib/python3.13/site-packages/invoke/executor.py", line 140, in execute
       >     result = call.task(*args, **call.kwargs)
       >   File "/nix/store/6wvdjsgszrgznzfzl0bczqsi4z6nd8mh-python3.13-invoke-2.2.1/lib/python3.13/site-packages/invoke/tasks.py", line 138, in __call__
       >     result = self.body(*args, **kwargs)
       >   File "/build/source/py/tasks.py", line 277, in type_stubs
       >     modules = [m for m in find_modal_modules() if len(get_wrapped_types(m))]
       >                                                       ~~~~~~~~~~~~~~~~~^^^
       >   File "/build/source/py/tasks.py", line 266, in get_wrapped_types
       >     module = importlib.import_module(module_name)
       >   File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/build/source/py/modal/experimental/ipython.py", line 8, in <module>
       >     from IPython.core.magic import Magics, line_magic, magics_class
       > ModuleNotFoundError: No module named 'IPython'
```

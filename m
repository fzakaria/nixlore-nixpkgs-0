From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Sun, 29 Nov 2026 02:09:04 +0000
Message-ID: <580509.c7249241745@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#issuecomment-7249241745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke `python3Packages.home-assistant-chip-wheels`:
```
python3 ../../third_party/pigweed/repo/pw_build/py/pw_build/python_runner.py --gn-root ../../ --current-path ../.. --default-toolchain=//build/toolchain/custom:custom --current-toolchain=//third_party/pigweed/repo/pw_build/python_toolchain:python --capture-output --module piptools --python-virtualenv-config python/gen/matter_build_venv/venv_metadata.json --python-dep-list-files python/gen/matter_build_venv._compile_requirements_metadata_path_list.txt -- compile --resolver=backtracking --allow-unsafe --output-file python/gen/matter_build_venv/compiled_requirements.txt python/gen/matter_build_venv/generated_requirements.txt ../../scripts/setup/requirements.build.txt ../../scripts/tests/requirements.txt
/nix/store/ha2x65lvv20qs8fk2zzrx2mvc3nw83y2-python3.14-pip-26.2.2/lib/python3.14/site-packages/pip/_vendor/__init__.py:33: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  __import__(modulename, globals(), locals(), level=0)
Traceback (most recent call last):
  File "<frozen runpy>", line 203, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/3rrwyr7fbi7cvahnaxiy9xqm869kc39m-python3.14-pip-tools-7.7.0/lib/python3.14/site-packages/piptools/__main__.py", line 19, in <module>
    cli()
    ~~~^^
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 1653, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 1560, in main
    rv = self.invoke(ctx)
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 2054, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 1414, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/core.py", line 911, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/ahvbvzjmvcci2ns8ny8fg3i8bbfqnwgm-python3.14-click-8.5.1/lib/python3.14/site-packages/click/decorators.py", line 34, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/3rrwyr7fbi7cvahnaxiy9xqm869kc39m-python3.14-pip-tools-7.7.0/lib/python3.14/site-packages/piptools/scripts/compile.py", line 500, in cli
    results = resolver.resolve(max_rounds=max_rounds)
  File "/nix/store/3rrwyr7fbi7cvahnaxiy9xqm869kc39m-python3.14-pip-tools-7.7.0/lib/python3.14/site-packages/piptools/resolver.py", line 641, in resolve
    assert isinstance(resolver_result, Result)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError
```
@mweinelt Should we revert this change?

From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maubot: migrate to pyproject
Date: Fri, 10 Jul 2026 11:40:38 +0000
Message-ID: <528120.c4934908836@nixpkgs.nixlore.dev>
In-Reply-To: <528120@nixpkgs.nixlore.dev>
References: <528120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528120#issuecomment-4934908836
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build, because `sqlalchemy_1_3` is broken:

```
$ hydra-check python314Packages.sqlalchemy_1_3
Build Status for nixpkgs.python314Packages.sqlalchemy_1_3.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.python314Packages.sqlalchemy_1_3.x86_64-linux
✖ (Failed)  python3.14-sqlalchemy-1.3.24  2026-07-08  https://hydra.nixos.org/build/336830567
✖ (Failed)  python3.14-sqlalchemy-1.3.24  2026-06-26  https://hydra.nixos.org/build/332876717
✖ (Failed)  python3.14-sqlalchemy-1.3.24  2026-06-21  https://hydra.nixos.org/build/329667762
✖ (Failed)  python3.14-sqlalchemy-1.3.24  2026-04-23  https://hydra.nixos.org/build/326894610
✖ (Failed)  python3.14-sqlalchemy-1.3.24  2026-04-09  https://hydra.nixos.org/build/324320192
```

We should probably disable some broken tests in this case:

```
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/ext/mypy --ignore-glob=test/aaa_profiling --numprocesses=12
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/9cjvmbwyzc1bgic5c91mq14d81vx7sqr-python3.14-sqlalchemy-1.3.24/lib/python3.14/site-packages/sqlalchemy/util/_concurrency_py3k.py", line 191, in get_event_loop
INTERNALERROR>     return asyncio.get_running_loop()
INTERNALERROR>            ~~~~~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR> RuntimeError: no running event loop
INTERNALERROR>
INTERNALERROR> During handling of the above exception, another exception occurred:
INTERNALERROR>
INTERNALERROR> Traceback (most recent call last):
INTERNALERROR>   File "/nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/main.py", line 316, in wrap_session
INTERNALERROR>     config.hook.pytest_sessionstart(session=session)
INTERNALERROR>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
INTERNALERROR>   File "/nix/store/z8zm1d0h20y4bgf3gv65nh9fxdbgqhiw-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py", line 512, in __call__
INTERNALERROR>     return self._hookexec(self.name, self._hookimpls.copy(), kwargs, firstresult)
INTERNALERROR>            ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR>   File "/nix/store/z8zm1d0h20y4bgf3gv65nh9fxdbgqhiw-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py", line 120, in _hookexec
INTERNALERROR>     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR>            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR>   File "/nix/store/z8zm1d0h20y4bgf3gv65nh9fxdbgqhiw-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py", line 167, in _multicall
INTERNALERROR>     raise exception
INTERNALERROR>   File "/nix/store/z8zm1d0h20y4bgf3gv65nh9fxdbgqhiw-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py", line 121, in _multicall
INTERNALERROR>     res = hook_impl.function(*args)
INTERNALERROR>   File "/build/source/test/../lib/sqlalchemy/testing/plugin/pytestplugin.py", line 129, in pytest_sessionstart
INTERNALERROR>     asyncio._assume_async(plugin_base.post_begin)
INTERNALERROR>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR>   File "/nix/store/9cjvmbwyzc1bgic5c91mq14d81vx7sqr-python3.14-sqlalchemy-1.3.24/lib/python3.14/site-packages/sqlalchemy/testing/asyncio.py", line 50, in _assume_async
INTERNALERROR>     return _util_async_run(fn, *args, **kwargs)
INTERNALERROR>   File "/nix/store/9cjvmbwyzc1bgic5c91mq14d81vx7sqr-python3.14-sqlalchemy-1.3.24/lib/python3.14/site-packages/sqlalchemy/util/_concurrency_py3k.py", line 172, in _util_async_run
INTERNALERROR>     loop = get_event_loop()
INTERNALERROR>   File "/nix/store/9cjvmbwyzc1bgic5c91mq14d81vx7sqr-python3.14-sqlalchemy-1.3.24/lib/python3.14/site-packages/sqlalchemy/util/_concurrency_py3k.py", line 193, in get_event_loop
INTERNALERROR>     return asyncio.get_event_loop_policy().get_event_loop()
INTERNALERROR>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
INTERNALERROR>   File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/asyncio/events.py", line 718, in get_event_loop
INTERNALERROR>     raise RuntimeError('There is no current event loop in thread %r.'
INTERNALERROR>                        % threading.current_thread().name)
INTERNALERROR> RuntimeError: There is no current event loop in thread 'MainThread'.
```

I do not know enough about sqlalchemy to debug what is going on here.

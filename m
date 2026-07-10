From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.sqlalchemy_1_3
Date: Fri, 10 Jul 2026 14:01:12 +0000
Message-ID: <540355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540355
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Have `services.maubot.enable = true;` somewhere in your configuration and rebuild.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337039950

### Relevant log output

```console
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test/ext/mypy --ignore-glob=test/aaa_profiling --numprocesses=2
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

### Additional context

_No response_

### System metadata

Build system (Arch laptop):
```  
- system: `"x86_64-linux"`
- host os: `Linux 7.1.3-arch1-1, Arch Linux, noversion, rolling`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `not found`
```

Target system (QEMU VM):
```
- system: `"x86_64-linux"`
- host os: `Linux 7.1.2, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/gdsajkamj68va7gl12sdqj4q562jg6rm-source`
```

### Notify maintainers

@chayleaf (Maubot)
sqlalchemy doesn't have maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540355

From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcp-nixos: 1.0.3 -> 2.1.0; python3Packages.pydocket: add missing dependency
Date: Tue, 13 Jan 2026 12:00:43 +0000
Message-ID: <479651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479651
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/utensils/mcp-nixos/compare/v1.0.3..v2.1.0

Supersedes #477583

Was exploding without the optional lua dep in pydocket:
```bash
➜  nixpkgs git:(nixos-mcp-bump) ✗ ./result/bin/mcp-nixos 


                    ╭──────────────────────────────────────────────────────────────────────────────╮                    
                    │                                                                              │                    
                    │                                                                              │                    
                    │                         ▄▀▀ ▄▀█ █▀▀ ▀█▀ █▀▄▀█ █▀▀ █▀█                        │                    
                    │                         █▀  █▀█ ▄▄█  █  █ ▀ █ █▄▄ █▀▀                        │                    
                    │                                                                              │                    
                    │                                                                              │                    
                    │                                FastMCP 2.14.2                                │                    
                    │                            https://gofastmcp.com                             │                    
                    │                                                                              │                    
                    │                    🖥  Server:      mcp-nixos                                 │                    
                    │                    🚀 Deploy free: https://fastmcp.cloud                     │                    
                    │                                                                              │                    
                    ╰──────────────────────────────────────────────────────────────────────────────╯                    
                    ╭──────────────────────────────────────────────────────────────────────────────╮                    
                    │                          ✨ FastMCP 3.0 is coming!                           │                    
                    │         Pin fastmcp<3 in production, then upgrade when you're ready.         │                    
                    ╰──────────────────────────────────────────────────────────────────────────────╯                    


Traceback (most recent call last):
  File "/nix/store/lp72z0sgb82jl8aija7jv7q1941mqrh6-mcp-nixos-2.1.0/bin/.mcp-nixos-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/lp72z0sgb82jl8aija7jv7q1941mqrh6-mcp-nixos-2.1.0/lib/python3.13/site-packages/mcp_nixos/server.py", line 1834, in main
    mcp.run()
    ~~~~~~~^^
  File "/nix/store/6lh7a90g7pbnb4smag72sqj8zmadpwci-python3.13-fastmcp-2.14.2/lib/python3.13/site-packages/fastmcp/server/server.py", line 634, in run
    anyio.run(
    ~~~~~~~~~^
        partial(
        ^^^^^^^^
    ...<4 lines>...
        )
        ^
    )
    ^
  File "/nix/store/qggi7gp4zawrkzn8kqfpbzvzl31dbcai-python3.13-anyio-4.12.0/lib/python3.13/site-packages/anyio/_core/_eventloop.py", line 75, in run
    return async_backend.run(func, args, {}, backend_options)
           ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qggi7gp4zawrkzn8kqfpbzvzl31dbcai-python3.13-anyio-4.12.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py", line 2365, in run
    return runner.run(wrapper())
           ~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/asyncio/base_events.py", line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File "/nix/store/qggi7gp4zawrkzn8kqfpbzvzl31dbcai-python3.13-anyio-4.12.0/lib/python3.13/site-packages/anyio/_backends/_asyncio.py", line 2348, in wrapper
    return await func(*args)
           ^^^^^^^^^^^^^^^^^
  File "/nix/store/6lh7a90g7pbnb4smag72sqj8zmadpwci-python3.13-fastmcp-2.14.2/lib/python3.13/site-packages/fastmcp/server/server.py", line 609, in run_async
    await self.run_stdio_async(
    ...<2 lines>...
    )
  File "/nix/store/6lh7a90g7pbnb4smag72sqj8zmadpwci-python3.13-fastmcp-2.14.2/lib/python3.13/site-packages/fastmcp/server/server.py", line 2502, in run_stdio_async
    async with self._lifespan_manager():
               ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6lh7a90g7pbnb4smag72sqj8zmadpwci-python3.13-fastmcp-2.14.2/lib/python3.13/site-packages/fastmcp/server/server.py", line 572, in _lifespan_manager
    self._docket_lifespan(),
    ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/contextlib.py", line 214, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6lh7a90g7pbnb4smag72sqj8zmadpwci-python3.13-fastmcp-2.14.2/lib/python3.13/site-packages/fastmcp/server/server.py", line 408, in _docket_lifespan
    async with Docket(
               ~~~~~~^
        name=settings.docket.name,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
        url=settings.docket.url,
        ^^^^^^^^^^^^^^^^^^^^^^^^
    ) as docket:
    ^
  File "/nix/store/f864wiqip9fmsdq60zl1djscwf97z60r-python3.13-pydocket-0.16.3/lib/python3.13/site-packages/docket/docket.py", line 219, in __aenter__
    self._connection_pool = await connection_pool_from_url(self.url)
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f864wiqip9fmsdq60zl1djscwf97z60r-python3.13-pydocket-0.16.3/lib/python3.13/site-packages/docket/_redis.py", line 50, in connection_pool_from_url
    return await _memory_connection_pool(url)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f864wiqip9fmsdq60zl1djscwf97z60r-python3.13-pydocket-0.16.3/lib/python3.13/site-packages/docket/_redis.py", line 61, in _memory_connection_pool
    _patch_fakeredis_lua_runtime()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/f864wiqip9fmsdq60zl1djscwf97z60r-python3.13-pydocket-0.16.3/lib/python3.13/site-packages/docket/_redis.py", line 104, in _patch_fakeredis_lua_runtime
    from fakeredis.commands_mixins.scripting_mixin import (
    ...<6 lines>...
    )
  File "/nix/store/5ggs3p56j0sp3cfgs2zr2xa86si2gkjh-python3.13-fakeredis-2.32.0/lib/python3.13/site-packages/fakeredis/commands_mixins/scripting_mixin.py", line 10, in <module>
    import lupa
ModuleNotFoundError: No module named 'lupa'
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479651
base-commit: bd9f99f9f598fee65ed501eabd20938352383625

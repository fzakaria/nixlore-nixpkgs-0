From: "ModestTG" <ModestTG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.cross-web
Date: Fri, 30 Oct 2026 16:47:13 +0000
Message-ID: <581049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581049
X-GitHub-Login: ModestTG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-26.05#legacyPackages.x86_64-linux.python313Packages.cross-web`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351180703

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.13.17, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.3.0, anyio-4.15.1, Faker-40.1.2, hypothesis-6.151.10
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 92 items                                                             

tests/request/test_aiohttp.py ......                                     [  6%]
tests/request/test_async_http_request.py ..............                  [ 21%]
tests/request/test_base.py .....                                         [ 27%]
tests/request/test_chalice.py .....                                      [ 32%]
tests/request/test_coverage_lines.py .......                             [ 40%]
tests/request/test_django.py ....                                        [ 44%]
tests/request/test_flask.py ....                                         [ 48%]
tests/request/test_litestar.py ..                                        [ 51%]
tests/request/test_litestar_extended.py .....                            [ 56%]
tests/request/test_quart.py ..                                           [ 58%]
tests/request/test_sanic.py ..                                           [ 60%]
tests/request/test_sanic_coverage.py ..                                  [ 63%]
tests/request/test_starlette.py FF                                       [ 65%]
tests/request/test_starlette_extended.py ....                            [ 69%]
tests/request/test_testing.py ......                                     [ 76%]
tests/response/test_fastapi.py ..                                        [ 78%]
tests/response/test_response.py ...                                      [ 81%]
tests/response/test_response_extended.py ..........                      [ 92%]
tests/response/test_response_to_fastapi.py ...                           [ 95%]
tests/test_exceptions.py ....                                            [100%]

=================================== FAILURES ===================================
____________________________ test_starlette_adapter ____________________________

    @pytest.mark.asyncio
    async def test_starlette_adapter() -> None:
        from starlette.applications import Starlette
        from starlette.responses import JSONResponse
        from starlette.routing import Route
>       from starlette.testclient import TestClient

tests/request/test_starlette.py:19: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/d9vs8pg87q2zvci5fpfy4xayppp422jc-python3.13-starlette-1.1.0/lib/python3.13/site-packages/starlette/testclient.py:45: in <module>
    _PortalFactoryType = Callable[[], AbstractContextManager[anyio.abc.BlockingPortal]]
                                                             ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/7wrfrn2lczck3smvrd8501gb7k1q1g5n-python3.13-anyio-4.15.1/lib/python3.13/site-packages/anyio/_lazyimport.py:35: in __getattr__
    emit_deprecation_warning(module_name, name, new_name)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

module_name = 'anyio.abc', name = 'BlockingPortal'
target = 'anyio.from_thread.BlockingPortal'

    def emit_deprecation_warning(module_name: str, name: str, target: str) -> None:
>       warnings.warn(
            f"The {module_name}.{name} alias is deprecated, use {target} instead.",
            DeprecationWarning,
            stacklevel=3,
        )
E       DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.

/nix/store/7wrfrn2lczck3smvrd8501gb7k1q1g5n-python3.13-anyio-4.15.1/lib/python3.13/site-packages/anyio/_lazyimport.py:84: DeprecationWarning
_______________________ test_starlette_adapter_form_data _______________________

    @pytest.mark.asyncio
    async def test_starlette_adapter_form_data() -> None:
        from starlette.applications import Starlette
        from starlette.responses import JSONResponse
        from starlette.routing import Route
>       from starlette.testclient import TestClient

tests/request/test_starlette.py:51: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/d9vs8pg87q2zvci5fpfy4xayppp422jc-python3.13-starlette-1.1.0/lib/python3.13/site-packages/starlette/testclient.py:45: in <module>
    _PortalFactoryType = Callable[[], AbstractContextManager[anyio.abc.BlockingPortal]]
                                                             ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/7wrfrn2lczck3smvrd8501gb7k1q1g5n-python3.13-anyio-4.15.1/lib/python3.13/site-packages/anyio/_lazyimport.py:35: in __getattr__
    emit_deprecation_warning(module_name, name, new_name)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

module_name = 'anyio.abc', name = 'BlockingPortal'
target = 'anyio.from_thread.BlockingPortal'

    def emit_deprecation_warning(module_name: str, name: str, target: str) -> None:
>       warnings.warn(
            f"The {module_name}.{name} alias is deprecated, use {target} instead.",
            DeprecationWarning,
            stacklevel=3,
        )
E       DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.

/nix/store/7wrfrn2lczck3smvrd8501gb7k1q1g5n-python3.13-anyio-4.15.1/lib/python3.13/site-packages/anyio/_lazyimport.py:84: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/request/test_starlette.py::test_starlette_adapter - DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.
FAILED tests/request/test_starlette.py::test_starlette_adapter_form_data - DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.
========================= 2 failed, 90 passed in 4.18s =========================
```
### Additional context

This is a dependency for pkgs.netbox. How I discovered the build failure.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.3) 2.35.3`
 - nixpkgs: `/nix/store/x605rbj3d9bjxd3zdnqy0iphq7g6ly50-source`
```
### Notify maintainers

No maintainers listed in meta.maintainers.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581049

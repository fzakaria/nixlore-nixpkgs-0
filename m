From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Sun, 19 Oct 2025 18:32:55 +0000
Message-ID: <451542.rc2443434065@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2443405101@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2443405101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2443434065
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pythonImportsCheck = [ "impit" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Disable tests that fail in the sandboxed build environment.
> +  # - basic_client_test.py: Fails with "impit.ConnectError: Failed to connect to the server" due to network restrictions.
> +  # - async_client_test.py & response_test.py: Fail with "Failed: async def functions are not natively supported".

response_test.py fails even though I've added pytest-asyncio.

```
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
plugins: asyncio-1.1.0
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 260 items / 249 deselected / 11 selected

impit-python/test/response_test.py F..........                           [100%]

=================================== FAILURES ===================================
_________________________________ test_setattr _________________________________
async def functions are not natively supported.
You need to install a suitable plugin for your async framework, for example:
  - anyio
  - pytest-asyncio
  - pytest-tornasync
  - pytest-trio
  - pytest-twisted
=========================== short test summary info ============================
FAILED impit-python/test/response_test.py::test_setattr - Failed: async def functions are not natively supported.
================= 1 failed, 10 passed, 249 deselected in 0.28s =================
error: builder for '/nix/store/m70vgpnhvvfrcr3rkb0jy8b4xnapgafb-python3.13-impit-0.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > Check whether the following modules can be imported: impit
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ \(TestBasicRequests\)\ and\ not\ \(TestRequestBody\)\ and\ not\ \(TestStreamRequest\)
       > ============================= test session starts ==============================
       > platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
       > rootdir: /build/source
       > plugins: asyncio-1.1.0
       > asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
       > collected 260 items / 249 deselected / 11 selected
       >
       > impit-python/test/response_test.py F..........                           [100%]
       >
       > =================================== FAILURES ===================================
       > _________________________________ test_setattr _________________________________
       > async def functions are not natively supported.
       > You need to install a suitable plugin for your async framework, for example:
       >   - anyio
       >   - pytest-asyncio
       >   - pytest-tornasync
       >   - pytest-trio
       >   - pytest-twisted
       > =========================== short test summary info ============================
       > FAILED impit-python/test/response_test.py::test_setattr - Failed: async def functions are not natively supported.
       > ================= 1 failed, 10 passed, 249 deselected in 0.28s =================
       For full logs, run:
         nix log /nix/store/m70vgpnhvvfrcr3rkb0jy8b4xnapgafb-python3.13-impit-0.7.1.drv
```

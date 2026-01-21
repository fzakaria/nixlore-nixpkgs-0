From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: 0.30.1 -> 0.30.3
Date: Wed, 21 Jan 2026 02:07:54 +0000
Message-ID: <482146.c3775787144@nixpkgs.nixlore.dev>
In-Reply-To: <482146@nixpkgs.nixlore.dev>
References: <482146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482146#issuecomment-3775787144
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`exo` failure due to bindings failure that seems unrelated:
```
pytest flags: -m pytest rust/exo_pyo3_bindings/tests/
============================= test session starts ==============================
platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-5097-2393183190/exo/rust/exo_pyo3_bindings
configfile: pyproject.toml
plugins: asyncio-1.3.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=f
unction
collected 1 item                                                               

rust/exo_pyo3_bindings/tests/test_python.py::test_sleep_on_multiple_items 
thread '<unnamed>' (16203639) panicked at /nix/var/nix/builds/nix-5097-2393183190/exo-pyo3-bindings-1.0.63-vendo
r/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
FAILED [100%]

=================================== FAILURES ===================================
_________________________ test_sleep_on_multiple_items _________________________

    @pytest.mark.asyncio
    async def test_sleep_on_multiple_items() -> None:
        print("PYTHON: starting handle")
>       h = NetworkingHandle(Keypair.generate_ed25519())
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       RuntimeError

rust/exo_pyo3_bindings/tests/test_python.py:10: RuntimeError
----------------------------- Captured stdout call -----------------------------
PYTHON: starting handle
=========================== short test summary info ============================
FAILED rust/exo_pyo3_bindings/tests/test_python.py::test_sleep_on_multiple_items - RuntimeError
============================== 1 failed in 0.37s ===============================

```

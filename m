From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 31 Mar 2026 17:40:54 +0000
Message-ID: <493089.rc3017360197@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3012564936@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3012564936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3017360197
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +  dependencies = [ typing-extensions ];
> +  optional-dependencies.compile = [ sigtools ];
> +
> +  nativeCheckInputs = [
> +    gevent
> +    mypy

Required for tests:
```
FAILED test/type_stub_e2e_test.py::test_mypy_assertions - FileNotFoundError: [Errno 2] No such file or directory: 'mypy'
FAILED test/type_stub_e2e_test.py::test_failing_assertion[e2e_example_export.BlockingFoo(1)-incompatible type "int"; expected "str"] - FileNotFoundError: [Errno 2] No such file or directory: >
FAILED test/type_stub_e2e_test.py::test_failing_assertion[blocking_foo.some_static()-Missing positional argument "arg" in call to "some_static"] - FileNotFoundError: [Errno 2] No such file or>
FAILED test/type_stub_e2e_test.py::test_failing_assertion[blocking_foo.some_static(True)-Argument 1 to "some_static" of "BlockingFoo" has incompatible type "bool"] - FileNotFoundError: [Errno>
FAILED test/type_stub_e2e_test.py::test_failing_assertion[e2e_example_export.listify(123)-Value of type variable "_T_Blocking" of "__call__" of "__listify_spec" cannot be "int"] - FileNotFoun>
FAILED test/type_stub_e2e_test.py::test_failing_assertion[\nasync def a() -> None:\n    aio_res = await e2e_example_export.returns_foo.aio("hello")\n-Too many arguments for "aio" of "__return>
=========== 6 failed, 155 passed, 3 skipped, 5 deselected in 39.59s ============
```

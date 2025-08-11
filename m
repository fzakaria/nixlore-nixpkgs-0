From: "hendrikheil" <hendrikheil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyglove: init at 0.4.5
Date: Mon, 11 Aug 2025 16:13:20 +0000
Message-ID: <429789.c3175668620@nixpkgs.nixlore.dev>
In-Reply-To: <429789@nixpkgs.nixlore.dev>
References: <429789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429789#issuecomment-3175668620
X-GitHub-Login: hendrikheil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this test might not be producing reliable results. On my local machine it passes, on my own GHA review run it fails on different inputs.

Should I just disable it?

## `nixpkgs-review` result for [#429789](https://github.com/NixOS/nixpkgs/pull/429789)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429789`

Logs: https://github.com/hendrikheil/nixpkgs-review-gha/actions/runs/16885234135

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pyglove
- python312Packages.pyglove.dist
- python313Packages.pyglove
- python313Packages.pyglove.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pyglove
- python312Packages.pyglove.dist
- python313Packages.pyglove
- python313Packages.pyglove.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pyglove
- python313Packages.pyglove.dist

  :white_check_mark: 2 packages built:

- python312Packages.pyglove
- python312Packages.pyglove.dist

---

Error logs: `x86_64-darwin`

python313Packages.pyglove
<pre>pyglove/core/views/base_test.py:273
  /nix/build/nix-build-python3.13-pyglove-0.4.5.drv-3804-3887194227/source/pyglove/core/views/base_test.py:273: PytestCollectionWarning: cannot collect test class 'TestView' because it has a __init__ constructor (from: pyglove/core/views/base_test.py)
    class TestView(View):

pyglove/core/views/base_test.py:347
  /nix/build/nix-build-python3.13-pyglove-0.4.5.drv-3804-3887194227/source/pyglove/core/views/base_test.py:347: PytestCollectionWarning: cannot collect test class 'TestView2' because it has a __init__ constructor (from: pyglove/core/views/base_test.py)
    class TestView2(View):

pyglove/core/typing/type_conversion_test.py::BuiltInConversionsTest::test_datetime_to_int
  /nix/build/nix-build-python3.13-pyglove-0.4.5.drv-3804-3887194227/source/pyglove/core/typing/type_conversion_test.py:133: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    now = datetime.datetime.utcfromtimestamp(timestamp)

pyglove/core/typing/type_conversion_test.py::BuiltInConversionsTest::test_datetime_to_int
  /nix/build/nix-build-python3.13-pyglove-0.4.5.drv-3804-3887194227/source/pyglove/core/typing/value_specs.py:324: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    value = converter(value)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyglove/ext/evolution/base_test.py::EvolutionTest::test_thread_safety - AssertionError: Lists differ: [TypeError("The output is expected to be a[36...
======= 1 failed, 1623 passed, 1 skipped, 4 warnings in 92.88s (0:01:32) =======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyglove
- python312Packages.pyglove.dist
- python313Packages.pyglove
- python313Packages.pyglove.dist

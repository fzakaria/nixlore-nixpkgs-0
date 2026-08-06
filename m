From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Thu, 06 Aug 2026 21:02:49 +0000
Message-ID: <465626.c5209105926@nixpkgs.nixlore.dev>
In-Reply-To: <465626@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#issuecomment-5209105926
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests seems to fail:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465626`
Commit: `cd0d669397a67a44f9d6019e65ec6047f38368a3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.colcon-cmake
- python314Packages.colcon-cmake

---

python313Packages.colcon-cmake
<pre>                # Input string was garbage. Assert parsing failed.
                assert parsed_version is None
            else:
&gt;               assert parsed_version._version.release[0:3] == expected_version
                       ^^^^^^^^^^^^^^^^^^^^^^^

test/test_parse_cmake_version.py:36:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (&lt;Version(&#x27;3.0.0&#x27;)&gt;,), kwargs = {}

    @functools.wraps(arg)
    def wrapper(*args, **kwargs):
&gt;       warn(msg, category=category, stacklevel=stacklevel + 1)
E       DeprecationWarning: Version._version is private and will be removed soon

/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/warnings.py:636: DeprecationWarning
=========================== short test summary info ============================
FAILED test/test_parse_cmake_version.py::test_parse_cmake_version - DeprecationWarning: Version._version is private and will be removed soon
==================== 1 failed, 7 passed, 2 skipped in 0.25s ====================</pre>

python314Packages.colcon-cmake
<pre>                # Input string was garbage. Assert parsing failed.
                assert parsed_version is None
            else:
&gt;               assert parsed_version._version.release[0:3] == expected_version
                       ^^^^^^^^^^^^^^^^^^^^^^^

test/test_parse_cmake_version.py:36:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (&lt;Version(&#x27;3.0.0&#x27;)&gt;,), kwargs = {}

    @functools.wraps(arg)
    def wrapper(*args, **kwargs):
&gt;       _wm.warn(msg, category=category, stacklevel=stacklevel + 1)
E       DeprecationWarning: Version._version is private and will be removed soon

/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/_py_warnings.py:799: DeprecationWarning
=========================== short test summary info ============================
FAILED test/test_parse_cmake_version.py::test_parse_cmake_version - DeprecationWarning: Version._version is private and will be removed soon
==================== 1 failed, 7 passed, 2 skipped in 0.26s ====================</pre>

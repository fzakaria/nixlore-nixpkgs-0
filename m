From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.nipype: 1.10.0 -> 1.11.0
Date: Sun, 22 Mar 2026 14:35:19 +0000
Message-ID: <496102.c4106359302@nixpkgs.nixlore.dev>
In-Reply-To: <496102@nixpkgs.nixlore.dev>
References: <496102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496102#issuecomment-4106359302
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496102`
Commit: `a1234208aa0c57fe6cfcd050e0bf37984c6bda91`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.etelemetry
- python313Packages.etelemetry.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.etelemetry
- python314Packages.etelemetry.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python313Packages.etelemetry
- python313Packages.etelemetry.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.etelemetry
- python314Packages.etelemetry.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist

  :white_check_mark: 12 packages built:

- python313Packages.etelemetry
- python313Packages.etelemetry.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python314Packages.etelemetry
- python314Packages.etelemetry.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.nipype
- python314Packages.nipype.dist

---

Error logs: `x86_64-linux`

python313Packages.etelemetry
<pre>etelemetry/client.py:38: RuntimeError
_____________________________ test_check_available _____________________________

    @pytest.mark.skipif(no_cxn, reason=&quot;No connection&quot;)
    def test_check_available():
        repo = &quot;invalidrepo&quot;
        res = check_available_version(repo, &quot;0.1.0&quot;)
        assert res is None
        repo = &quot;github/hub&quot;
        res = check_available_version(repo, &quot;0.1.0&quot;)
&gt;       assert &quot;version&quot; in res
               ^^^^^^^^^^^^^^^^
E       TypeError: argument of type &#x27;NoneType&#x27; is not iterable

etelemetry/tests/test_client.py:66: TypeError
=========================== short test summary info ============================
FAILED etelemetry/tests/test_client.py::test_etrequest - RuntimeError: Connection to server could not be made
FAILED etelemetry/tests/test_client.py::test_get_project - RuntimeError: Connection to server could not be made
FAILED etelemetry/tests/test_client.py::test_check_available - TypeError: argument of type &#x27;NoneType&#x27; is not iterable
========================= 3 failed, 1 passed in 1.98s ==========================</pre>

python314Packages.etelemetry
<pre>etelemetry/client.py:38: RuntimeError
_____________________________ test_check_available _____________________________

    @pytest.mark.skipif(no_cxn, reason=&quot;No connection&quot;)
    def test_check_available():
        repo = &quot;invalidrepo&quot;
        res = check_available_version(repo, &quot;0.1.0&quot;)
        assert res is None
        repo = &quot;github/hub&quot;
        res = check_available_version(repo, &quot;0.1.0&quot;)
&gt;       assert &quot;version&quot; in res
               ^^^^^^^^^^^^^^^^
E       TypeError: argument of type &#x27;NoneType&#x27; is not a container or iterable

etelemetry/tests/test_client.py:66: TypeError
=========================== short test summary info ============================
FAILED etelemetry/tests/test_client.py::test_etrequest - RuntimeError: Connection to server could not be made
FAILED etelemetry/tests/test_client.py::test_get_project - RuntimeError: Connection to server could not be made
FAILED etelemetry/tests/test_client.py::test_check_available - TypeError: argument of type &#x27;NoneType&#x27; is not a container or iterable
========================= 3 failed, 1 passed in 2.08s ==========================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.niworkflows
<pre>            mem_str = os.popen(&quot;sysctl hw.memsize&quot;).read().strip().split(&quot; &quot;)[-1]
&gt;           memory_gb = float(mem_str) / (1024.0**3)
                        ^^^^^^^^^^^^^^
E           ValueError: could not convert string to float: &#x27;&#x27;

/nix/store/r96iv77g8s5zh4wkzzwsfc3bdfq5n0v4-python3.13-nipype-1.11.0/lib/python3.13/site-packages/nipype/utils/profiler.py:213: ValueError
=============================== warnings summary ===============================
niworkflows/interfaces/freesurfer.py:45
  /nix/var/nix/builds/nix-53894-4238795527/source/niworkflows/interfaces/freesurfer.py:45: PendingDeprecationWarning: Niworkflows will be deprecating reporting in favor of a standalone library &quot;nireports&quot;.
    from .reportlets.registration import BBRegisterRPT, MRICoregRPT

niworkflows/interfaces/reportlets/base.py:29
  /nix/var/nix/builds/nix-53894-4238795527/source/niworkflows/interfaces/reportlets/base.py:29: PendingDeprecationWarning: Niworkflows will be deprecating visualizations in favor of a standalone library &quot;nireports&quot;.
    from ...viz.utils import compose_view, cuts_from_bbox

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED niworkflows/engine/tests/test_plugin.py::test_plugin_defaults - ValueError: could not convert string to float: &#x27;&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
=========== 1 failed, 2 passed, 19 deselected, 2 warnings in 12.40s ============</pre>

python314Packages.niworkflows
<pre>            mem_str = os.popen(&quot;sysctl hw.memsize&quot;).read().strip().split(&quot; &quot;)[-1]
&gt;           memory_gb = float(mem_str) / (1024.0**3)
                        ^^^^^^^^^^^^^^
E           ValueError: could not convert string to float: &#x27;&#x27;

/nix/store/x2wjc98k6zp506hgzg3n7wsj4m8kb11n-python3.14-nipype-1.11.0/lib/python3.14/site-packages/nipype/utils/profiler.py:213: ValueError
=============================== warnings summary ===============================
niworkflows/interfaces/freesurfer.py:45
  /nix/var/nix/builds/nix-55882-2671461295/source/niworkflows/interfaces/freesurfer.py:45: PendingDeprecationWarning: Niworkflows will be deprecating reporting in favor of a standalone library &quot;nireports&quot;.
    from .reportlets.registration import BBRegisterRPT, MRICoregRPT

niworkflows/interfaces/reportlets/base.py:29
  /nix/var/nix/builds/nix-55882-2671461295/source/niworkflows/interfaces/reportlets/base.py:29: PendingDeprecationWarning: Niworkflows will be deprecating visualizations in favor of a standalone library &quot;nireports&quot;.
    from ...viz.utils import compose_view, cuts_from_bbox

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED niworkflows/engine/tests/test_plugin.py::test_plugin_defaults - ValueError: could not convert string to float: &#x27;&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
============ 1 failed, 2 passed, 19 deselected, 2 warnings in 8.95s ============</pre>

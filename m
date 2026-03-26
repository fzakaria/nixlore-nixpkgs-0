From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: fix build
Date: Thu, 26 Mar 2026 23:16:19 +0000
Message-ID: <501673.c4138942045@nixpkgs.nixlore.dev>
In-Reply-To: <501673@nixpkgs.nixlore.dev>
References: <501673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501673#issuecomment-4138942045
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501673`
Commit: `54f8e040701b9e3274f0a9bea624cdb831489656`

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

Error logs: `aarch64-darwin`

python313Packages.niworkflows
<pre>            mem_str = os.popen(&quot;sysctl hw.memsize&quot;).read().strip().split(&quot; &quot;)[-1]
&gt;           memory_gb = float(mem_str) / (1024.0**3)
                        ^^^^^^^^^^^^^^
E           ValueError: could not convert string to float: &#x27;&#x27;

/nix/store/lai4jk5f2sqjrbjzlz2zfc7f5g39vxjw-python3.13-nipype-1.11.0/lib/python3.13/site-packages/nipype/utils/profiler.py:213: ValueError
=============================== warnings summary ===============================
niworkflows/interfaces/freesurfer.py:45
  /nix/var/nix/b/14hf8zjplmdxf5kk133rh1g3dq/source/niworkflows/interfaces/freesurfer.py:45: PendingDeprecationWarning: Niworkflows will be deprecating reporting in favor of a standalone library &quot;nireports&quot;.
    from .reportlets.registration import BBRegisterRPT, MRICoregRPT

niworkflows/interfaces/reportlets/base.py:29
  /nix/var/nix/b/14hf8zjplmdxf5kk133rh1g3dq/source/niworkflows/interfaces/reportlets/base.py:29: PendingDeprecationWarning: Niworkflows will be deprecating visualizations in favor of a standalone library &quot;nireports&quot;.
    from ...viz.utils import compose_view, cuts_from_bbox

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED niworkflows/engine/tests/test_plugin.py::test_plugin_args_noconfig - ValueError: could not convert string to float: &#x27;&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
============ 1 failed, 2 passed, 20 deselected, 2 warnings in 8.08s ============</pre>

python314Packages.niworkflows
<pre>            mem_str = os.popen(&quot;sysctl hw.memsize&quot;).read().strip().split(&quot; &quot;)[-1]
&gt;           memory_gb = float(mem_str) / (1024.0**3)
                        ^^^^^^^^^^^^^^
E           ValueError: could not convert string to float: &#x27;&#x27;

/nix/store/3jrywdbcms154rlgww7gnf6ipbg5icz7-python3.14-nipype-1.11.0/lib/python3.14/site-packages/nipype/utils/profiler.py:213: ValueError
=============================== warnings summary ===============================
niworkflows/interfaces/freesurfer.py:45
  /nix/var/nix/b/4sr3spplha07vlv2zdn9lbk9jd/source/niworkflows/interfaces/freesurfer.py:45: PendingDeprecationWarning: Niworkflows will be deprecating reporting in favor of a standalone library &quot;nireports&quot;.
    from .reportlets.registration import BBRegisterRPT, MRICoregRPT

niworkflows/interfaces/reportlets/base.py:29
  /nix/var/nix/b/4sr3spplha07vlv2zdn9lbk9jd/source/niworkflows/interfaces/reportlets/base.py:29: PendingDeprecationWarning: Niworkflows will be deprecating visualizations in favor of a standalone library &quot;nireports&quot;.
    from ...viz.utils import compose_view, cuts_from_bbox

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED niworkflows/engine/tests/test_plugin.py::test_plugin_args_noconfig - ValueError: could not convert string to float: &#x27;&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
============ 1 failed, 2 passed, 20 deselected, 2 warnings in 7.60s ============</pre>

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lib50: 3.2.1 -> 3.2.3
Date: Sun, 23 Aug 2026 07:15:36 +0000
Message-ID: <555652.c5384793244@nixpkgs.nixlore.dev>
In-Reply-To: <555652@nixpkgs.nixlore.dev>
References: <555652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555652#issuecomment-5384793244
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555652`
Commit: `0c16c1e96e64fd0511d88eb1163ba2059c210537`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- check50
- compare50
- submit50

  :white_check_mark: 2 packages built:

- python313Packages.lib50
- python314Packages.lib50

---

Error logs: `aarch64-darwin`

check50
<pre>    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.
Did not find version 3.4.0 in the output of the command /nix/store/v8wz4vxc20x0dsyjhi1l0y2370fb1mk8-check50-3.4.0/bin/check50 --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.check50-wrapped&quot;, line 6, in &lt;module&gt;
    from check50.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/__init__.py&quot;, line 26, in &lt;module&gt;
    from ._api import (
    ...&lt;9 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/_api.py&quot;, line 13, in &lt;module&gt;
    from . import internal, regex
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/internal.py&quot;, line 8, in &lt;module&gt;
    import lib50
  File &quot;{{storeDir}}/lib/python3.14/site-packages/lib50/__init__.py&quot;, line 8, in &lt;module&gt;
    _LOCAL_PATH = _pathlib.Path(&quot;~/.local/share/lib50&quot;).expanduser().absolute()
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1249, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.</pre>

compare50
<pre>    __import__(name)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/var/nix/builds/nix-44668-2137853476/source/tests/winnowing_tests.py&quot;, line 6, in &lt;module&gt;
    import compare50.comparators._winnowing as winnowing
  File &quot;/nix/var/nix/builds/nix-44668-2137853476/source/compare50/__init__.py&quot;, line 16, in &lt;module&gt;
    from . import comparators, preprocessors, passes
  File &quot;/nix/var/nix/builds/nix-44668-2137853476/source/compare50/passes.py&quot;, line 44, in &lt;module&gt;
    class misspellings(Pass):
    ...&lt;11 lines&gt;...
        comparator = comparators.Misspellings(path)
  File &quot;/nix/var/nix/builds/nix-44668-2137853476/source/compare50/passes.py&quot;, line 52, in misspellings
    ref = importlib.resources.files(&#x27;compare50.comparators&#x27;) / &#x27;english_dictionary.txt&#x27;
          ^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;importlib&#x27; has no attribute &#x27;resources&#x27;

----------------------------------------------------------------------
Ran 3 tests in 0.000s

FAILED (errors=3)</pre>

submit50
<pre>                    ~~~~~~~~~~^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/lib50/__init__.py&quot;, line 8, in &lt;module&gt;
    _LOCAL_PATH = _pathlib.Path(&quot;~/.local/share/lib50&quot;).expanduser().absolute()
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1249, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.
Did not find version 3.2.1 in the output of the command /nix/store/zmr4y30jawb43qa5jm0zrkrgwwkwvv28-submit50-3.2.1/bin/submit50 --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.submit50-wrapped&quot;, line 6, in &lt;module&gt;
    from submit50.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/submit50/__init__.py&quot;, line 9, in &lt;module&gt;
    CONFIG_LOADER = __import__(&quot;lib50&quot;).config.Loader(&quot;submit50&quot;)
                    ~~~~~~~~~~^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/lib50/__init__.py&quot;, line 8, in &lt;module&gt;
    _LOCAL_PATH = _pathlib.Path(&quot;~/.local/share/lib50&quot;).expanduser().absolute()
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1249, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.</pre>

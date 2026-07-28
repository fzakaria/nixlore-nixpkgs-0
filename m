From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 28 Jul 2026 11:59:50 +0000
Message-ID: <519230.c5103853598@nixpkgs.nixlore.dev>
In-Reply-To: <519230@nixpkgs.nixlore.dev>
References: <519230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519230#issuecomment-5103853598
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519230`
Commit: `dfdf15d59a405016fb5ccc48aecbb91028303588`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.ipydatagrid
- python314Packages.ipydatagrid

  :white_check_mark: 2 packages built:

- python313Packages.bqplot
- python314Packages.bqplot

---

python313Packages.ipydatagrid
<pre>        assert data_object[&quot;data&quot;].equals(expected_output[&quot;data&quot;])
&gt;       assert data_object[&quot;schema&quot;] == expected_output[&quot;schema&quot;]
E       AssertionError: assert {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;} == {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;}
E
E         Omitting 3 identical items, use -vv to show
E         Differing items:
E         {&#x27;fields&#x27;: [{&#x27;name&#x27;: &#x27;key&#x27;, &#x27;type&#x27;: &#x27;string&#x27;, &#x27;extDtype&#x27;: &#x27;str&#x27;}, {&#x27;name&#x27;: &#x27;A&#x27;, ...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/test_datagrid.py:180: AssertionError
=============================== warnings summary ===============================
../../nix/store/ibz3ac3s5vxr2pnksfb15g2b8qa9aipj-python3.13-bqscales-0.3.7/lib/python3.13/site-packages/bqscales/traits.py:56
  /nix/store/ibz3ac3s5vxr2pnksfb15g2b8qa9aipj-python3.13-bqscales-0.3.7/lib/python3.13/site-packages/bqscales/traits.py:56: DeprecationWarning: metadata {&#x27;args&#x27;: (None,)} was set from the constructor. With traitlets 4.1, metadata should be set using the .tag() method, e.g., Int().tag(key1=&#x27;value1&#x27;, key2=&#x27;value2&#x27;)
    super(Date, self).__init__(args=args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_datagrid.py::test_data_object_generation - AssertionError: assert {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;} == {&#x27;fields&#x27;: [{...: ...
=================== 1 failed, 32 passed, 1 warning in 1.36s ====================</pre>

python314Packages.ipydatagrid
<pre>        assert data_object[&quot;data&quot;].equals(expected_output[&quot;data&quot;])
&gt;       assert data_object[&quot;schema&quot;] == expected_output[&quot;schema&quot;]
E       AssertionError: assert {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;} == {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;}
E
E         Omitting 3 identical items, use -vv to show
E         Differing items:
E         {&#x27;fields&#x27;: [{&#x27;name&#x27;: &#x27;key&#x27;, &#x27;type&#x27;: &#x27;string&#x27;, &#x27;extDtype&#x27;: &#x27;str&#x27;}, {&#x27;name&#x27;: &#x27;A&#x27;, ...
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/test_datagrid.py:180: AssertionError
=============================== warnings summary ===============================
../../nix/store/gkrbk3mwnv6jm538s5qvpdr1pncpzvq3-python3.14-bqscales-0.3.7/lib/python3.14/site-packages/bqscales/traits.py:56
  /nix/store/gkrbk3mwnv6jm538s5qvpdr1pncpzvq3-python3.14-bqscales-0.3.7/lib/python3.14/site-packages/bqscales/traits.py:56: DeprecationWarning: metadata {&#x27;args&#x27;: (None,)} was set from the constructor. With traitlets 4.1, metadata should be set using the .tag() method, e.g., Int().tag(key1=&#x27;value1&#x27;, key2=&#x27;value2&#x27;)
    super(Date, self).__init__(args=args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_datagrid.py::test_data_object_generation - AssertionError: assert {&#x27;fields&#x27;: [{...: &#x27;ipydguuid&#x27;} == {&#x27;fields&#x27;: [{...: ...
=================== 1 failed, 32 passed, 1 warning in 1.23s ====================</pre>

---

Build of `ipydatagrid` fails because of pandas v3 update. Its unrelated to this change.

From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.verspec: migrate to pyproject
Date: Mon, 25 May 2026 19:58:28 +0000
Message-ID: <524160.c4536866430@nixpkgs.nixlore.dev>
In-Reply-To: <524160@nixpkgs.nixlore.dev>
References: <524160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524160#issuecomment-4536866430
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524160`
Commit: [`7b35520b8883c5342c70e8b270461b9618b06f27`](https://github.com/NixOS/nixpkgs/commit/7b35520b8883c5342c70e8b270461b9618b06f27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b35520b8883c5342c70e8b270461b9618b06f27..pull/524160/head))
Merge: [`61f9c152459cc069b9b59291933905876ca530b1`](https://github.com/NixOS/nixpkgs/commit/61f9c152459cc069b9b59291933905876ca530b1)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/26416718441

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mike (python313Packages.mike)
- python313Packages.verspec
- python314Packages.mike
- python314Packages.verspec

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mike (python313Packages.mike)
- python313Packages.verspec
- python314Packages.mike
- python314Packages.verspec

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mike (python313Packages.mike)
- python314Packages.mike

  :white_check_mark: 2 packages built:

- python313Packages.verspec
- python314Packages.verspec

---

mike
<pre>
self = &lt;test.integration.test_serve.TestServe testMethod=test_from_subdir&gt;

    def test_from_subdir(self):
        os.mkdir(&#x27;sub&#x27;)
        with pushd(&#x27;sub&#x27;):
            self._check_serve([&#x27;-F&#x27;, &#x27;../mkdocs.yml&#x27;])
&gt;           self._check_serve([&#x27;-b&#x27;, &#x27;gh-pages&#x27;, &#x27;-r&#x27;, &#x27;origin&#x27;])

/nix/build/nix-6817-2071441724/source/test/integration/test_serve.py:53:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/build/nix-6817-2071441724/source/test/integration/test_serve.py:40: in _check_serve
    self.assertEqual(stdout_start,
E   AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctrl+C to quit.\n&#x27;
E   + Starting server at http://localhost:8888/
E   + Press Ctrl+C to quit.
=========================== short test summary info ============================
FAILED test/integration/test_serve.py::TestServe::test_diverged_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_from_subdir - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
================== 2 failed, 436 passed in 1033.51s (0:17:13) ==================</pre>

python314Packages.mike
<pre>__________________________ TestServe.test_from_subdir __________________________

self = &lt;test.integration.test_serve.TestServe testMethod=test_from_subdir&gt;

    def test_from_subdir(self):
        os.mkdir(&#x27;sub&#x27;)
        with pushd(&#x27;sub&#x27;):
&gt;           self._check_serve([&#x27;-F&#x27;, &#x27;../mkdocs.yml&#x27;])

/nix/build/nix-6817-2071441723/source/test/integration/test_serve.py:52:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/build/nix-6817-2071441723/source/test/integration/test_serve.py:40: in _check_serve
    self.assertEqual(stdout_start,
E   AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctrl+C to quit.\n&#x27;
E   + Starting server at http://localhost:8888/
E   + Press Ctrl+C to quit.
=========================== short test summary info ============================
FAILED test/integration/test_serve.py::TestServe::test_diverged_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_from_subdir - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
================== 2 failed, 436 passed in 1042.59s (0:17:22) ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mike (python313Packages.mike)
- python314Packages.mike

  :white_check_mark: 2 packages built:

- python313Packages.verspec
- python314Packages.verspec

---

mike
<pre>            commit.add_file(git_utils.FileInfo(
                &#x27;file.txt&#x27;, &#x27;this is some text&#x27;
            ))
        clone_rev = git_utils.get_latest_commit(&#x27;gh-pages&#x27;)
        check_call_silent([&#x27;git&#x27;, &#x27;fetch&#x27;, &#x27;origin&#x27;])

&gt;       self._check_serve(err_output=(
            &#x27;warning: gh-pages has diverged from origin/gh-pages\n&#x27;
        ))

/nix/build/nix-6808-1818054682/source/test/integration/test_serve.py:119:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/build/nix-6808-1818054682/source/test/integration/test_serve.py:40: in _check_serve
    self.assertEqual(stdout_start,
E   AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctrl+C to quit.\n&#x27;
E   + Starting server at http://localhost:8888/
E   + Press Ctrl+C to quit.
=========================== short test summary info ============================
FAILED test/integration/test_serve.py::TestServe::test_diverged_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
================== 1 failed, 437 passed in 254.33s (0:04:14) ===================</pre>

python314Packages.mike
<pre>
        stage_dir(&#x27;serve_clone&#x27;)
        check_call_silent([&#x27;git&#x27;, &#x27;clone&#x27;, self.stage, &#x27;.&#x27;])
        git_config()

&gt;       self._check_serve()

/nix/build/nix-6808-1818054683/source/test/integration/test_serve.py:62:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/build/nix-6808-1818054683/source/test/integration/test_serve.py:40: in _check_serve
    self.assertEqual(stdout_start,
E   AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctrl+C to quit.\n&#x27;
E   + Starting server at http://localhost:8888/
E   + Press Ctrl+C to quit.
=========================== short test summary info ============================
FAILED test/integration/test_serve.py::TestServe::test_behind_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_diverged_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_from_subdir - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_local_empty - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
================== 4 failed, 434 passed in 259.38s (0:04:19) ===================</pre>

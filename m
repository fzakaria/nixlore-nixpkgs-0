From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-odoc: init at 0.1.1
Date: Wed, 26 Aug 2026 09:07:52 +0000
Message-ID: <544047.r5028605350@nixpkgs.nixlore.dev>
In-Reply-To: <544047@nixpkgs.nixlore.dev>
References: <544047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544047#pullrequestreview-5028605350
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Probably needs an `excludeBrokenTreeSitterJson = true;`, for the tests to work.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544047`
Commit: `b5fd25abd761873e67d36b4d47ec3ec3fb55dfcc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tree-sitter-grammars.tree-sitter-odoc
- python314Packages.tree-sitter-grammars.tree-sitter-odoc

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-odoc

---

python313Packages.tree-sitter-grammars.tree-sitter-odoc
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links
E         Field required [type=missing, input_value={&#x27;version&#x27;: &#x27;0.1.0&#x27;}, input_type=dict]
E           For further information visit https://errors.pydantic.dev/2.13/v/missing

/nix/store/77rmwjqgql9nbzvjv43ycjcqnlp7gd0y-python3.13-tree-sitter-odoc-0.1.1/lib/python3.13/site-packages/tree_sitter_odoc/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/tree-sitter-odoc-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-odoc
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links
E         Field required [type=missing, input_value={&#x27;version&#x27;: &#x27;0.1.0&#x27;}, input_type=dict]
E           For further information visit https://errors.pydantic.dev/2.13/v/missing

/nix/store/qa0m302qfn6g18j400bjyxcwadzq4fy5-python3.14-tree-sitter-odoc-0.1.1/lib/python3.14/site-packages/tree_sitter_odoc/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/tree-sitter-odoc-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.31s ====================</pre>

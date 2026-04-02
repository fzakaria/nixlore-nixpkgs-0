From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.ipynb-nvim: init at 0-unstable-2026-01-31
Date: Thu, 02 Apr 2026 22:39:42 +0000
Message-ID: <506121.c4180849982@nixpkgs.nixlore.dev>
In-Reply-To: <506121@nixpkgs.nixlore.dev>
References: <506121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506121#issuecomment-4180849982
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python313Packages.tree-sitter-grammars.tree-sitter-ipynb` doesn't seem to build

```
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/python-tree-sitter-ipynb-source
configfile: pyproject.toml
collected 2 items                                                              

tests/test_language.py .F                                                [100%]

=================================== FAILURES ===================================
_________________________________ test_config __________________________________

    def test_config():
      # This test only checks if we can parse the tree-sitter.json, if one exists.
      # (Not all grammars have one yet).
>     config()

tests/test_language.py:20: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def config() -> TreeSitterConfig | None:
        grammar_path = Path("/nix/store/762di83zglfgrivyjpwh7c5l9mn1i4p8-tree-sitter-ipynb-0-unstable-2026-01-31")
        json_path = grammar_path / "tree-sitter.json"
        if not json_path.exists():
            return None
    
        # Massage each grammar's path into an absolute path so later code
        # can find queries, etc.
>       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.file-types
E         List should have at least 1 item after validation, not 0 [type=too_short, input_value=[], input_type=list]
E           For further information visit https://errors.pydantic.dev/2.12/v/too_short

/nix/store/bxcxnka4v676bq822h3s78rgsk2g8ja5-python3.13-python-tree-sitter-ipynb-0+unstable20260131/lib/python3.13/site-packages/tree_sitter_ipynb/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-ipynb-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.19s ====================
```

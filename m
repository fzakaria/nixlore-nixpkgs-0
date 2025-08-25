From: "ckoehler" <ckoehler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider-chat: build failure b/c of tree-sitter
Date: Mon, 25 Aug 2025 20:55:11 +0000
Message-ID: <436883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436883
X-GitHub-Login: ckoehler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Per recommendation in [another issue](https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3221599515), opening a new issue.

Aider-chat build breaks because of some changes to tree-sitter.

### Steps to reproduce

Try to build aider-chat

### Expected behaviour

Should build

### Screenshots

_No response_

### Relevant log output
```console
self = <aider.repomap.RepoMap object at 0x13605a630>
fname = '/private/tmp/nix-build-aider-chat-0.86.1.drv-0/source/tests/fixtures/sample-code-base/sample.js'
rel_fname = 'tests/fixtures/sample-code-base/sample.js'

    def get_tags_raw(self, fname, rel_fname):
        lang = filename_to_lang(fname)
        if not lang:
            return

        try:
            language = get_language(lang)
            parser = get_parser(lang)
        except Exception as err:
            print(f"Skipping file {fname}: {err}")
            return

        query_scm = get_scm_fname(lang)
        if not query_scm.exists():
            return
        query_scm = query_scm.read_text()

        code = self.io.read_text(fname)
        if not code:
            return
        tree = parser.parse(bytes(code, "utf-8"))

        # Run the tags queries
        query = language.query(query_scm)
>       captures = query.captures(tree.root_node)
                   ^^^^^^^^^^^^^^
E       AttributeError: 'tree_sitter.Query' object has no attribute 'captures'

aider/repomap.py:289: AttributeError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMap::test_get_repo_map_excludes_added_files - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMap::test_get_repo_map_with_identifiers - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMap::test_repo_map_refresh_auto - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMap::test_repo_map_refresh_files - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_arduino - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_c - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_chatito - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_clojure - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_commonlisp - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_cpp - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_d - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_dart - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_elisp - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_elixir - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_elm - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_gleam - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_go - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_hcl - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_java - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_javascript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_kotlin - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_lua - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_matlab - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ocaml_interface - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_php - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_pony - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_properties - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_python - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_r - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_racket - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_ruby - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_rust - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_scala - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_solidity - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_swift - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_tsx - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_typescript - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_udev - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_repo_map_sample_code_base - AttributeError: 'tree_sitter.Query' object has no attribute 'captures'
===== 42 failed, 417 passed, 1 skipped, 15 deselected in 203.88s (0:03:23) =====
```
### Additional context

Looks like the same issue as #425560, but the [PR to patch this](https://github.com/NixOS/nixpkgs/pull/425990) was [reverted](https://github.com/NixOS/nixpkgs/commit/b6554c9f0eafd8248986e43ae646c344631be30b), I think because tree-sitter was planned to be reverted?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/qdpngwc9f0rr4ph265nwwz4hmfq8xjz9-source`

### Notify maintainers

- @happysalada
- @yzx9

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436883

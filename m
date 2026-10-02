From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aider-chat
Date: Fri, 02 Oct 2026 21:53:34 +0000
Message-ID: <569596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569596
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A aider-chat

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347838659

### Relevant log output

```console
=========================== short test summary info ============================
FAILED tests/basic/test_coder.py::TestCoder::test_choose_fence - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_gpt_edit_to_dirty_file - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_gpt_edit_to_existing_file_not_in_repo - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_keyboard_interrupt_handling - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_message_sanity_after_partial_response - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_new_file_edit_one_commit - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_only_commit_gpt_edited_file - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_deletion - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_run_with_file_utf_unicode_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_suggest_shell_commands - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_coder.py::TestCoder::test_token_limit_error_handling - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_create_new_file_with_other_file_in_chat - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_editblock.py::TestUtils::test_full_edit_dry_run - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_litellm_exceptions_load - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_exceptions_tuple - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_get_ex_info - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_rate_limit_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_context_window_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_exceptions.py::test_openrouter_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_scripting.py::TestScriptingAPI::test_basic_scripting - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_litellm_exceptions - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_sendchat.py::TestSendChat::test_simple_send_attribute_error - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
FAILED tests/basic/test_wholefile.py::TestWholeFileCoder::test_full_edit - ValueError: VectorStoreSearchError is in litellm but not in aider's excepti...
========== 25 failed, 435 passed, 1 skipped, 14 deselected in 50.76s ===========
```

### Additional context

My guess is that this package started failing after `python3Packages` was bumped to 3.14, but that is just a guess

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7-zen1, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@happysalada @yzx9 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569596

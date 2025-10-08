From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: awscli2
Date: Wed, 08 Oct 2025 02:20:51 +0000
Message-ID: <449755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449755
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- use latest nixos-unstable
- try and build awscli2
- fails pytestCheckPhase phase due to a failing test: `TestBasicWizardApplication.test_can_answer_single_prompt`
- several tests in `tests/unit/customizations/wizard/test_app.py` seem to fail.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/308957212

### Relevant log output
```console
error: Cannot build '/nix/store/bvwaf7d8a2m49kpsmfjlmsng80fpbiyj-awscli2-2.30.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fy1qmm8yfsw361mj5c5ycbqfb8s092gp-awscli2-2.30.6-dist
         /nix/store/ndjw5xffc02r3myq627fxjiikkqc9g5l-awscli2-2.30.6
       Last 20 log lines:
       > FAILED tests/unit/customizations/wizard/test_app.py::TestApiCallWizardApplication::test_uses_choices_from_api_call - AssertionError: assert {} == {'choose_poli...'policy1_arn'}
       > FAILED tests/unit/customizations/wizard/test_app.py::TestDetailsWizardApplication::test_get_details_for_choice - assert '' == '{\n    "poli..._document"\n}'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestDetailsWizardApplication::test_can_switch_focus_to_details_panel - AttributeError: 'NoneType' object has no attribute 'name'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestDetailsWizardApplication::test_can_toggle_save_panel - AttributeError: 'NoneType' object has no attribute 'name'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestDetailsWizardApplication::test_can_set_details_toolbar_text - AttributeError: 'ToolbarView' object has no attribute 'alternative_content'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPreviewWizardApplication::test_details_panel_visible_by_default - AssertionError: assert 'details_buffer' in []
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPreviewWizardApplication::test_get_details_for_choice - AssertionError: assert '' == 'First option details'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPreviewWizardApplication::test_get_details_for_second_choice - AssertionError: assert '' == 'Second option details'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestSharedConfigWizardApplication::test_uses_choices_from_api_call - AssertionError: assert {} == {'choose_profile': 'profile1'}
       > FAILED tests/unit/customizations/wizard/test_app.py::TestRunWizardApplication::test_run_wizard_execute - AssertionError: expected call not found.
       > FAILED tests/unit/customizations/wizard/test_app.py::TestRunWizardApplication::test_run_wizard_captures_and_displays_errors - AssertionError: assert '' == 'Encountered ...creating role'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestRunWizardApplication::test_can_change_answers_on_run_wizard_failure - AssertionError: assert ConditionalContainer(<prompt_toolkit.layout.containe...
       > FAILED tests/unit/customizations/wizard/test_app.py::TestRunWizardApplication::test_can_switch_exception_panel - AssertionError: assert 'error_bar' in []
       > FAILED tests/unit/customizations/wizard/test_app.py::TestRunWizardApplication::test_toolbar_has_exception_panel_hot_key - AttributeError: 'ToolbarView' object has no attribute 'alternative_content'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptCompletionWizardApplication::test_show_completions_for_buffer_text - AttributeError: 'NoneType' object has no attribute 'completions'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptCompletionWizardApplication::test_choose_completion_on_Enter_and_stays_on_the_same_prompt - AssertionError: assert '' == 'file1'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptCompletionWizardApplication::test_switch_completions_on_tab - AssertionError: assert '' == 'file2'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptCompletionWizardApplication::test_switch_completions_on_back_tab - AssertionError: assert '' == 'file1'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestSaveDetailsWizard::test_file_saved_to_disk - assert '' == '{\n    "foo": "bar"\n}'
       > = 44 failed, 4124 passed, 1 skipped, 2 deselected, 3 warnings in 1523.75s (0:25:23) =
       For full logs, run:
         nix log /nix/store/bvwaf7d8a2m49kpsmfjlmsng80fpbiyj-awscli2-2.30.6.drv
error: Cannot build '/nix/store/q0f2j474b1i3k54n19q2k9pgxs8q2v57-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ryd681lcdvqx91x77ik8bgqrjkjaq34v-system-path
error: Cannot build '/nix/store/hgin4n4f7mdn3ka3k4mnn7mkqpwawb82-nixos-system-redflake-stellaris16-25.11.20251006.8913c16.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kgs99arqjqx1fkf6f1j037qc4czjgna8-nixos-system-redflake-stellaris16-25.11.20251006.8913c16
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-xanmod1, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

@bhipple
@davegallant
@bryanasdev000
@devusb
@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449755

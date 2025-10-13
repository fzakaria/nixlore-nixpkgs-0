From: "mr-karan" <mr-karan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Mon, 13 Oct 2025 04:05:15 +0000
Message-ID: <450617.c3395784467@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3395784467
X-GitHub-Login: mr-karan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why this is marked closed. Still facing the same issue, on unstable channel:
```
FAILED tests/unit/customizations/wizard/test_app.py::TestSaveDetailsWizard::test_file_saved_to_disk - assert '' == '{\n    "foo": "bar"\n}'
= 44 failed, 4124 passed, 1 skipped, 2 deselected, 3 warnings in 1528.88s (0:25:28) =
error: Cannot build '/nix/store/bvwaf7d8a2m49kpsmfjlmsng80fpbiyj-awscli2-2.30.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fy1qmm8yfsw361mj5c5ycbqfb8s092gp-awscli2-2.30.6-dist
         /nix/store/ndjw5xffc02r3myq627fxjiikkqc9g5l-awscli2-2.30.6
       Last 25 log lines:
       > FAILED tests/unit/customizations/wizard/test_app.py::TestMixedPromptTypeWizardApplication::test_can_answer_buffer_prompt_followed_by_select_prompt - AssertionError: assert {} == {'buffer_inpu...ect_answer_1'}
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptWithDataConvertWizardApplication::test_can_convert_integers - AssertionError: assert {} == {'buffer_input_int': 100}
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptWithDataConvertWizardApplication::test_can_convert_bool - AssertionError: assert {} == {'buffer_inpu...input_int': 0}
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptWithDataConvertWizardApplication::test_show_error_and_stop_on_incorrect_input - AssertionError: assert '' == 'Encountered ... datatype int'
       > FAILED tests/unit/customizations/wizard/test_app.py::TestPromptWithDataConvertWizardApplication::test_clear_error_and_go_on_after_correction - AssertionError: assert '' == 'Encountered ... datatype int'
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
       > = 44 failed, 4124 passed, 1 skipped, 2 deselected, 3 warnings in 1528.88s (0:25:28) =
       For full logs, run:
         nix log /nix/store/bvwaf7d8a2m49kpsmfjlmsng80fpbiyj-awscli2-2.30.6.drv
```

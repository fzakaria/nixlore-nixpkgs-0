From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.22.1 -> 0.23.5
Date: Fri, 05 Sep 2025 10:27:03 +0000
Message-ID: <436502.c3257866894@nixpkgs.nixlore.dev>
In-Reply-To: <436502@nixpkgs.nixlore.dev>
References: <436502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436502#issuecomment-3257866894
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bulding this locally (linux_x86-64) tests fail for me:

```
thread 'hooks::system_mod::tests::test_system_module' panicked at src/hooks/system_mod.rs:201:14:
called `Result::unwrap()` on an `Err` value: ErrorRuntime("System command `/bin/cat file1` failed to execute: sh: line 1: /bin/cat: No such file or directory", none)


failures:
    hooks::system_mod::tests::test_system_module

test result: FAILED. 111 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/r4z3n8dlgrng87hglvrvff1vbbqrkabj-cargo-generate-0.23.5.drv' failed with exit code 101;
       last 25 log lines:
       > test tests::test_extract_toml_string ... ok
       > test hooks::system_mod::tests::test_system_module ... FAILED
       > test template_variables::test::names_must_start_with_word_char ... ok
       > test user_parsed_input::tests::should_appreviation_org_repo_to_github ... ok
       > test tests::auto_locate_template_returns_path_when_single_cargo_generate_is_found ... ok
       > test tests::auto_locate_template_prompts_when_multiple_cargo_generate_is_found ... ok
       > test tests::auto_locate_template_can_resolve_configured_subtemplates ... ok
       > test user_parsed_input::tests::should_support_colon_abbreviations ... ok
       > test tests::auto_locate_template_recurses_to_resolve_subtemplates ... ok
       > test copy::tests::test_special_liquid_file_handling ... ok
       >
       > failures:
       >
       > ---- hooks::system_mod::tests::test_system_module stdout ----
       >
       > thread 'hooks::system_mod::tests::test_system_module' panicked at src/hooks/system_mod.rs:201:14:
       > called `Result::unwrap()` on an `Err` value: ErrorRuntime("System command `/bin/cat file1` failed to execute: sh: line 1: /bin/cat: No such file or directory", none)
       >
       >
       > failures:
       >     hooks::system_mod::tests::test_system_module
       >
       > test result: FAILED. 111 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/r4z3n8dlgrng87hglvrvff1vbbqrkabj-cargo-generate-0.23.5.drv
```

they are trying to execute `/bin/cat` which is not allowed. We will need to patch this test or at very least disable it.

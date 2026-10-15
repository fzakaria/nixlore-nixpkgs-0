From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fixed darwin build failure
Date: Thu, 15 Oct 2026 10:01:43 +0000
Message-ID: <574333.rc4281607572@nixpkgs.nixlore.dev>
In-Reply-To: <574333.rc4280729553@nixpkgs.nixlore.dev>
References: <574333@nixpkgs.nixlore.dev> <574333.rc4280729553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574333#discussion_r4281607572
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -72,6 +72,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # PermissionDenied (Operation not permitted)
>      "--skip=change_password"
>      "--skip=multi_user_test"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Times out waiting for captured output on Darwin.

I agree that we should understand why it is failing, but for the record, even with these tests deselected, it is still failing for me.

```
┃        > failures:
┃        >     empty_history_search_can_be_cancelled::setup_2_tests_shells_bash_preexec_toml
┃        >     filter_switching_changes_results::workspace_1_false::setup_2_tests_shells_bash_preexec_toml
┃        >     filter_switching_changes_results::workspace_2_true::setup_2_tests_shells_bash_preexec_toml
┃        >     search_enter_accepts_and_runs::open_key_1_b__x12__::setup_2_tests_shells_bash_preexec_toml
┃        >     search_enter_accepts_and_runs::open_key_2_b__x1b_A__::setup_2_tests_shells_bash_preexec_toml
┃        >     search_survives_terminal_resize::size_1__24_80_::setup_2_tests_shells_bash_preexec_toml
┃        >     search_survives_terminal_resize::size_2__12_60_::setup_2_tests_shells_bash_preexec_toml
┃        >     selection_preserves_multiline_and_shell_quoting::enter_accept_1_false::setup_2_tests_shells_bash_preexec_toml
┃        >     selection_preserves_multiline_and_shell_quoting::enter_accept_2_true::setup_2_tests_shells_bash_preexec_toml
┃        >     selection_returns_for_editing::acceptance_1__true_b__t___::setup_2_tests_shells_bash_preexec_toml
┃        >     selection_returns_for_editing::acceptance_2__false_b__t___::setup_2_tests_shells_bash_preexec_toml
┃        >     selection_returns_for_editing::acceptance_3__false_b__r___::setup_2_tests_shells_bash_preexec_toml
┃        >     shell_hooks_record_history::setup_2_tests_shells_bash_preexec_toml
┃        >
┃        > test result: FAILED. 72 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out; finished in 61.50s
```

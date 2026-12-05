From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rage: 0.12.1 -> 0.13.0
Date: Sat, 05 Dec 2026 14:59:26 +0000
Message-ID: <596232.c7440032033@nixpkgs.nixlore.dev>
In-Reply-To: <596232@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232#issuecomment-7440032033
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, now the nixpkgs review action for the backport ran into a similar error but with a different test :/

But it did succeed on another host ... The tests seem more racy then it made the impression to me at first :(

```
error: Cannot build '/nix/store/308iksg8s5ff5cfpfyny7ramcfbq5d31-rage-0.13.0.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/d4dnig80hbn99gxgi0gvbg4rzq9a5zy4-rage-0.13.0
         Last 25 log lines:
         > test strict_decryption_ignores_unknown_stanzas_without_warning ... ok
         > test postquantum_files_do_not_warn ... ok
         > test strict_encryption_errors_do_not_leak_recipient_file_contents ... ok
         > test invalid_setting_rejected_before_output_or_input ... ok
         > test strict_decryption_rejects_classic_before_plaintext ... ok
         > test strict_decryption_names_each_new_classic_stanza_without_plaintext ... ok
         > test strict_encryption_rejects_classic_without_output ... ok
         > test warning_controls_and_successful_decryption ... ok
         > test warnings_never_replace_errors ... ok
         >
         > failures:
         >
         > ---- invalid_warning_setting_is_rejected_before_io stdout ----
         >
         > thread 'invalid_warning_setting_is_rejected_before_io' (7201) panicked at rage/tests/pqc_policy.rs:39:50:
         > called `Result::unwrap()` on an `Err` value: Os { code: 32, kind: BrokenPipe, message: "Broken pipe" }
         > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
         >
         >
         > failures:
         >     invalid_warning_setting_is_rejected_before_io
         >
         > test result: FAILED. 9 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
         >
         > error: test failed, to rerun pass `-p rage --test pqc_policy`
         For full logs, run:
           nix log /nix/store/308iksg8s5ff5cfpfyny7ramcfbq5d31-rage-0.13.0.drv
```

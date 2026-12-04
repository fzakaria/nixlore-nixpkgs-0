From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rage: 0.12.1 -> 0.13.0
Date: Fri, 04 Dec 2026 15:58:11 +0000
Message-ID: <596232.c7416690543@nixpkgs.nixlore.dev>
In-Reply-To: <596232@nixpkgs.nixlore.dev>
References: <596232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596232#issuecomment-7416690543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that test is racy? 

```
2026-12-04T15:20:24.1124645Z rage> running 10 tests
2026-12-04T15:20:24.1147904Z rage> test strict_decryption_ignores_unknown_stanzas_without_warning ... ok
2026-12-04T15:20:24.1163149Z rage> test postquantum_files_do_not_warn ... ok
2026-12-04T15:20:24.1186500Z rage> test invalid_warning_setting_is_rejected_before_io ... ok
2026-12-04T15:20:24.1194592Z rage> test strict_decryption_names_each_new_classic_stanza_without_plaintext ... ok
2026-12-04T15:20:24.1197022Z rage> test invalid_setting_rejected_before_output_or_input ... ok
2026-12-04T15:20:24.1205909Z rage> test strict_decryption_rejects_classic_before_plaintext ... ok
2026-12-04T15:20:24.1219125Z rage> test strict_encryption_errors_do_not_leak_recipient_file_contents ... FAILED
2026-12-04T15:20:24.1262991Z rage> test strict_encryption_rejects_classic_without_output ... ok
2026-12-04T15:20:24.1286524Z rage> test warning_controls_and_successful_decryption ... ok
2026-12-04T15:20:24.1356408Z rage> test warnings_never_replace_errors ... ok
2026-12-04T15:20:24.1356671Z rage> 
2026-12-04T15:20:24.1356814Z rage> failures:
2026-12-04T15:20:24.1356965Z rage> 
2026-12-04T15:20:24.1357240Z rage> ---- strict_encryption_errors_do_not_leak_recipient_file_contents stdout ----
2026-12-04T15:20:24.1357545Z rage> 
2026-12-04T15:20:24.1358142Z rage> thread 'strict_encryption_errors_do_not_leak_recipient_file_contents' (7224) panicked at rage/tests/pqc_policy.rs:39:50:
2026-12-04T15:20:24.1358737Z rage> called `Result::unwrap()` on an `Err` value: Os { code: 32, kind: BrokenPipe, message: "Broken pipe" }
2026-12-04T15:20:24.1359188Z rage> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
2026-12-04T15:20:24.1359483Z rage> 
2026-12-04T15:20:24.1359612Z rage> 
2026-12-04T15:20:24.1359747Z rage> failures:
2026-12-04T15:20:24.1359985Z rage>     strict_encryption_errors_do_not_leak_recipient_file_contents
2026-12-04T15:20:24.1360247Z rage> 
2026-12-04T15:20:24.1360532Z rage> test result: FAILED. 9 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s
2026-12-04T15:20:24.1360864Z rage> 
2026-12-04T15:20:24.1361081Z rage> error: test failed, to rerun pass `-p rage --test pqc_policy
```

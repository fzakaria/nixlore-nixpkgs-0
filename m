From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.7.5 -> 2026.7.8
Date: Fri, 17 Jul 2026 02:55:57 +0000
Message-ID: <542688.c4998531877@nixpkgs.nixlore.dev>
In-Reply-To: <542688@nixpkgs.nixlore.dev>
References: <542688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542688#issuecomment-4998531877
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now that i am looking at the logs the tests failed on nixpkgs-review-gh 
failure reason are same for x86_64-linux, aarch_64-linux,aarch_64-darwin 
[https://github.com/0xgsvs/nixpkgs-review-gha/actions/runs/29529426789/job/87725944976](url)
```
  mise> failures:
  mise> 
  mise> ---- task::task_script_parser::tests::test_task_template_tera_contrib_helpers stdout ----
  mise> 
  mise> thread 'task::task_script_parser::tests::test_task_template_tera_contrib_helpers' (27925) panicked at src/task/task_script_parser.rs:1216:14:
  mise> called `Result::unwrap()` on an `Err` value: Failed to render task script: echo {{ now() | date(format='%Y') }}
  mise> 
  mise> Caused by:
  mise>     Unknown timezone: UTC
  mise> 
  mise> Location:
  mise>     src/task/task_script_parser.rs:79:17
  mise> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  mise> 
  mise> ---- tera::tests::test_tera_contrib_helpers stdout ----
  mise> 
  mise> thread 'tera::tests::test_tera_contrib_helpers' (28053) panicked at src/tera.rs:1987:45:
  mise> called `Result::unwrap()` on an `Err` value: Error { kind: RenderingError(ReportError { message: "Unknown timezone: UTC", filename: "__tera_one_off", source: "{{ now() | date(format='%Y') | length }}", span:  @ 1:3-1:8 (3..8), notes: [] }), source: None }
  mise> 
  mise> 
  mise> failures:
  mise>     task::task_script_parser::tests::test_task_template_tera_contrib_helpers
  mise>     tera::tests::test_tera_contrib_helpers
  mise> 
  mise> test result: FAILED. 1717 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 4.03s
  mise> 
  mise> error: test failed, to rerun pass `--bin mise`
  error: Cannot build '/nix/store/lb3165w0aavj5vsbqf29b3hx4djjcva6-mise-2026.7.8.drv'.
         Reason: builder failed with exit code 101.
         Output paths:
           /nix/store/vy7kwwjl6mf6pagx38wxisf802i36f5d-mise-2026.7.8
         Last 25 log lines:
         > ---- task::task_script_parser::tests::test_task_template_tera_contrib_helpers stdout ----
         >
         > thread 'task::task_script_parser::tests::test_task_template_tera_contrib_helpers' (27925) panicked at src/task/task_script_parser.rs:1216:14:
         > called `Result::unwrap()` on an `Err` value: Failed to render task script: echo {{ now() | date(format='%Y') }}
         >
         > Caused by:
         >     Unknown timezone: UTC
         >
         > Location:
         >     src/task/task_script_parser.rs:79:17
         > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
         >
         > ---- tera::tests::test_tera_contrib_helpers stdout ----
         >
         > thread 'tera::tests::test_tera_contrib_helpers' (28053) panicked at src/tera.rs:1987:45:
         > called `Result::unwrap()` on an `Err` value: Error { kind: RenderingError(ReportError { message: "Unknown timezone: UTC", filename: "__tera_one_off", source: "{{ now() | date(format='%Y') | length }}", span:  @ 1:3-1:8 (3..8), notes: [] }), source: None }
         >
         >
         > failures:
         >     task::task_script_parser::tests::test_task_template_tera_contrib_helpers
         >     tera::tests::test_tera_contrib_helpers
         >
         > test result: FAILED. 1717 passed; 2 failed; 0 ignored; 0 measured; 1 filtered out; finished in 4.03s
         >
         > error: test failed, to rerun pass `--bin mise`
         For full logs, run:
           nix log /nix/store/lb3165w0aavj5vsbqf29b3hx4djjcva6-mise-2026.7.8.drv
  error: Cannot build '/nix/store/d22x9m2jc7nl5jg6ix22nkp8mb43nxxw-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/9i1i2h4qqry98fwm35nhl83d3y043ysl-review-shell
  1 package failed to build:
  mise
  ```

From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0, refactor by using upstream makefile
Date: Thu, 30 Oct 2025 04:57:23 +0000
Message-ID: <456893.c3466131330@nixpkgs.nixlore.dev>
In-Reply-To: <456893@nixpkgs.nixlore.dev>
References: <456893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456893#issuecomment-3466131330
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jujutsu build failure on aarch64-darwin? unfortunately I don't have knowledge about darwin.  
FYI, related log:
```
cargo-nextest>    Compiling serde_path_to_error v0.1.20
cargo-nextest>    Compiling serde_ignored v0.1.14
cargo-nextest>    Compiling home v0.5.11
cargo-nextest>    Compiling indent_write v2.2.0
cargo-nextest>    Compiling hex v0.4.3
cargo-nextest>    Compiling swrite v0.1.0
cargo-nextest>    Compiling color-eyre v0.6.5
cargo-nextest>    Compiling dialoguer v0.12.0
cargo-nextest>    Compiling nextest-runner v0.91.0 (/nix/build/nix-10633-2066158465/source/nextest-runner)
cargo-nextest> error: custom attribute panicked
cargo-nextest>   --> nextest-runner/src/usdt.rs:63:1
cargo-nextest>    |
cargo-nextest> 63 | #[usdt::provider(provider = "nextest")]
cargo-nextest>    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
cargo-nextest>    |
cargo-nextest>    = help: message: called `Result::unwrap()` on an `Err` value: IO(Os { code: 2, kind: NotFound, message: "No such file or directory" })
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:205:23
cargo-nextest>     |
cargo-nextest> 205 |           $crate::usdt::usdt_probes::run__done!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/imp.rs:381:9
cargo-nextest>     |
cargo-nextest> 381 | /         crate::fire_usdt!(UsdtRunDone {
cargo-nextest> 382 | |             run_id: self.run_id,
cargo-nextest> 383 | |             profile_name: self.profile.name().to_owned(),
cargo-nextest> 384 | |             total_tests: run_stats.initial_run_count,
cargo-nextest> ...   |
cargo-nextest> 389 | |             paused_nanos: _stopwatch_end.paused.as_nanos() as u64,
cargo-nextest> 390 | |         });
cargo-nextest>     | |__________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:198:23
cargo-nextest>     |
cargo-nextest> 198 |           $crate::usdt::usdt_probes::run__start!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/imp.rs:327:9
cargo-nextest>     |
cargo-nextest> 327 | /         crate::fire_usdt!(UsdtRunStart {
cargo-nextest> 328 | |             run_id: self.run_id,
cargo-nextest> 329 | |             profile_name: self.profile.name().to_owned(),
cargo-nextest> 330 | |             total_tests: self.test_list.test_count(),
cargo-nextest> 331 | |             filter_count: self.test_list.run_count(),
cargo-nextest> 332 | |             test_threads: self.test_threads,
cargo-nextest> 333 | |         });
cargo-nextest>     | |__________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:142:23
cargo-nextest>     |
cargo-nextest> 142 |           $crate::usdt::usdt_probes::test__attempt__done!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/executor.rs:935:9
cargo-nextest>     |
cargo-nextest> 935 | /         crate::fire_usdt!(UsdtTestAttemptDone {
cargo-nextest> 936 | |             attempt_id: test.test_instance.id().attempt_id(
cargo-nextest> 937 | |                 self.run_id,
cargo-nextest> 938 | |                 test.stress_index.map(|s| s.current),
cargo-nextest> ...   |
cargo-nextest> 952 | |             stress_total: test.stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 953 | |         });
cargo-nextest>     | |__________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:132:23
cargo-nextest>     |
cargo-nextest> 132 |           $crate::usdt::usdt_probes::test__attempt__start!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/executor.rs:730:9
cargo-nextest>     |
cargo-nextest> 730 | /         crate::fire_usdt!(UsdtTestAttemptStart {
cargo-nextest> 731 | |             attempt_id: test.test_instance.id().attempt_id(
cargo-nextest> 732 | |                 self.run_id,
cargo-nextest> 733 | |                 test.stress_index.map(|s| s.current),
cargo-nextest> ...   |
cargo-nextest> 745 | |             stress_total: test.stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 746 | |         });
cargo-nextest>     | |__________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:170:23
cargo-nextest>     |
cargo-nextest> 170 |           $crate::usdt::usdt_probes::setup__script__start!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/executor.rs:393:9
cargo-nextest>     |
cargo-nextest> 393 | /         crate::fire_usdt!(UsdtSetupScriptStart {
cargo-nextest> 394 | |             id: script
cargo-nextest> 395 | |                 .script_id
cargo-nextest> 396 | |                 .unique_id(self.run_id, script.stress_index.map(|s| s.current)),
cargo-nextest> ...   |
cargo-nextest> 403 | |             stress_total: script.stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 404 | |         });
cargo-nextest>     | |__________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:160:23
cargo-nextest>     |
cargo-nextest> 160 |           $crate::usdt::usdt_probes::test__attempt__slow!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/dispatcher.rs:574:17
cargo-nextest>     |
cargo-nextest> 574 | /                 crate::fire_usdt!(UsdtTestAttemptSlow {
cargo-nextest> 575 | |                     attempt_id: test_instance.id().attempt_id(
cargo-nextest> 576 | |                         self.run_id,
cargo-nextest> 577 | |                         stress_index.map(|s| s.current),
cargo-nextest> ...   |
cargo-nextest> 588 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 589 | |                 });
cargo-nextest>     | |__________________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:188:23
cargo-nextest>     |
cargo-nextest> 188 |           $crate::usdt::usdt_probes::setup__script__done!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/dispatcher.rs:503:17
cargo-nextest>     |
cargo-nextest> 503 | /                 crate::fire_usdt!(UsdtSetupScriptDone {
cargo-nextest> 504 | |                     id: script_id.unique_id(self.run_id, stress_index.map(|s| s.current)),
cargo-nextest> 505 | |                     run_id: self.run_id,
cargo-nextest> 506 | |                     script_id: script_id.to_string(),
cargo-nextest> ...   |
cargo-nextest> 513 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 514 | |                 });
cargo-nextest>     | |__________________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest> error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
cargo-nextest>    --> nextest-runner/src/usdt.rs:179:23
cargo-nextest>     |
cargo-nextest> 179 |           $crate::usdt::usdt_probes::setup__script__slow!(|| {
cargo-nextest>     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
cargo-nextest>     |
cargo-nextest>    ::: nextest-runner/src/runner/dispatcher.rs:460:17
cargo-nextest>     |
cargo-nextest> 460 | /                 crate::fire_usdt!(UsdtSetupScriptSlow {
cargo-nextest> 461 | |                     id: script_id.unique_id(self.run_id, stress_index.map(|s| s.current)),
cargo-nextest> 462 | |                     run_id: self.run_id,
cargo-nextest> 463 | |                     script_id: script_id.to_string(),
cargo-nextest> ...   |
cargo-nextest> 469 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
cargo-nextest> 470 | |                 });
cargo-nextest>     | |__________________- in this macro invocation
cargo-nextest>     |
cargo-nextest>     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
cargo-nextest> 
cargo-nextest>    Compiling enable-ansi-support v0.3.1
cargo-nextest> For more information about this error, try `rustc --explain E0433`.
cargo-nextest> error: could not compile `nextest-runner` (lib) due to 9 previous errors
error: Cannot build '/nix/store/v07kz1lnzy8ragcfmi3rcismmni0r6p4-cargo-nextest-0.9.108.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/587z9kpvnvglyliam541zl247s6x34yd-cargo-nextest-0.9.108
       Last 25 log lines:
       >     |
       >     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
       >
       > error[E0433]: failed to resolve: could not find `usdt_probes` in `usdt`
       >    --> nextest-runner/src/usdt.rs:179:23
       >     |
       > 179 |           $crate::usdt::usdt_probes::setup__script__slow!(|| {
       >     |                         ^^^^^^^^^^^ could not find `usdt_probes` in `usdt`
       >     |
       >    ::: nextest-runner/src/runner/dispatcher.rs:460:17
       >     |
       > 460 | /                 crate::fire_usdt!(UsdtSetupScriptSlow {
       > 461 | |                     id: script_id.unique_id(self.run_id, stress_index.map(|s| s.current)),
       > 462 | |                     run_id: self.run_id,
       > 463 | |                     script_id: script_id.to_string(),
       > ...   |
       > 469 | |                     stress_total: stress_index.and_then(|s| s.total.map(|t| t.get())),
       > 470 | |                 });
       >     | |__________________- in this macro invocation
       >     |
       >     = note: this error originates in the macro `crate::fire_usdt` (in Nightly builds, run with -Z macro-backtrace for more info)
       >
       >    Compiling enable-ansi-support v0.3.1
       > For more information about this error, try `rustc --explain E0433`.
       > error: could not compile `nextest-runner` (lib) due to 9 previous errors
       For full logs, run:
         nix log /nix/store/v07kz1lnzy8ragcfmi3rcismmni0r6p4-cargo-nextest-0.9.108.drv
error: Cannot build '/nix/store/vv5gn7kdlr7n6qf7ah1icppxxwghl6ba-cargo-nextest-hook.sh.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9k4gyfzc2bp53s2r86dzvmivp6a693ba-cargo-nextest-hook.sh
error: Cannot build '/nix/store/k8g6fp3v62ashl5wvjz9f558bf9x2jg0-jujutsu-0.34.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4iiszdaw7y4m2jcs6xl5p5iq65h7kfmn-jujutsu-0.34.0
error: Cannot build '/nix/store/9idp1qj7s448vnnglfxyi4w69xbf9ldh-jj-fzf-0.34.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8jiyjp62ccnj2zjhcj715s5azcjzsdcv-jj-fzf-0.34.0
error: Cannot build '/nix/store/9kyvpzg3ly4h1arpas0z4w6ahw5whb0b-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x2nfv62x2cy7kxahm0bx6mcaj5k88rd3-review-shell
1 package failed to build:
jj-fzf
error: build log of '/nix/store/9idp1qj7s448vnnglfxyi4w69xbf9ldh-jj-fzf-0.34.0.drv^*' is not available
error: build log of '/nix/store/8jiyjp62ccnj2zjhcj715s5azcjzsdcv-jj-fzf-0.34.0' is not available
```

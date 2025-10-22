From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixseparatedebuginfod2: v0.1.0 -> 1.0.1, replace nixseparatedebuginfod
Date: Wed, 22 Oct 2025 23:11:38 +0000
Message-ID: <452053.c3434490470@nixpkgs.nixlore.dev>
In-Reply-To: <452053@nixpkgs.nixlore.dev>
References: <452053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452053#issuecomment-3434490470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this test is flaky. I'll address this upstream later, but for now I think this is not a blocker. nixpkgs-review passes locally for me.

When trying to build the package locally I received a similar error:
```running 84 tests
test build_id::test_build_id_ok ... ok
test build_id::test_build_id_short ... ok
test build_id::test_build_id_bad_char ... ok
test store_path::test_store_path_badhash ... ok
test store_path::test_demangle_nominal ... ok
test store_path::test_demangle_noop ... ok
test store_path::test_store_path_escape ... ok
test store_path::test_store_path_hash ... ok
test store_path::test_store_path_name ... ok
test store_path::test_store_path_relative ... ok
test store_path::test_store_path_relative_bare_path ... ok
test store_path::test_store_path_relative_path ... ok
test store_path::test_store_path_root ... ok
test store_path::test_store_path_storedir ... ok
test store_path::test_store_path_truncated ... ok
test store_path::test_store_path_storedir2 ... ok
test utils::test_remove_recursively_if_exists_nonexisting_dir ... ok
test cache::tests::cleanup_not_expired ... ok
test source_selection::get_file_for_source_regression_pr_7 ... ok
test source_selection::get_file_for_source_glibc ... ok
test utils::test_remove_recursively_if_exists_symlink ... ok
test vfs::test::test_resolve_absolute_symlink_escape ... ok
test substituter::multiplex::tests::error_then_success ... ok
test vfs::test::test_resolve_dot_no_symlink ... ok
test vfs::test::test_resolve_dotdot_escape ... ok
test vfs::test::test_resolve_dotdot_file ... ok
test vfs::test::test_resolve_dotdot_no_symlink ... ok
test vfs::test::test_resolve_double_slash ... ok
test vfs::test::test_resolve_missing_file ... ok
test vfs::test::test_resolve_parent_of_root ... ok
test vfs::test::test_resolve_store_symlink_to_dir ... ok
test vfs::test::test_resolve_store_symlink_to_dir_to_escape ... ok
test vfs::test::test_resolve_store_symlink_to_missing_path ... ok
test vfs::test::test_resolve_store_symlink_to_file ... ok
test vfs::test::test_resolve_symlink_dotdot_escape ... ok
test vfs::test::test_resolve_symlink_to_dir ... ok
test vfs::test::test_resolve_symlink_loop ... ok
test vfs::test::test_resolve_use_file_as_dir ... ok
test nar::test_narinfo_to_nar_location ... ok
test vfs::test::test_resolve_dotdot_after_symlink ... ok
test cache::tests::does_not_fetch_twice ... ok
test utils::test_remove_recursively_if_exists_nonempty_dir ... ok
test cache::tests::cleanup_expired ... ok
test substituter::multiplex::tests::not_found ... ok
test source_selection::get_file_for_source_different_dir ... ok
test substituter::file::test_read_small_file_missing ... ok
test source_selection::get_file_for_source_overlay_easy ... ok
test source_selection::get_file_for_source_simple ... ok
test cache::tests::cleanup_not_expired_symlink ... ok
test cache::tests::cleanup_expired_but_held_lock ... ok
test source_selection::get_file_for_source_misleading_dir ... ok
test utils::test_remove_recursively_if_exists_file ... ok
test source_selection::get_file_for_source_overlay_nothing_to_do ... ok
test cache::tests::cleanup_expired_symlink ... ok
test debuginfod::test::test_source_missing_store_path ... ok
test source_selection::get_file_for_source_ambiguous ... ok
test substituter::multiplex::tests::nominal ... ok
test source_selection::get_file_for_source_overlay_other_path_patched ... ok
test source_selection::get_file_for_source_no_right_filename ... ok
test source_selection::get_file_for_source_overlay_choice ... ok
test substituter::multiplex::tests::unrecoverable_error ... ok
test substituter::file::test_read_small_file_big ... ok
test substituter::file::test_read_small_file_small ... ok
test cache::tests::locking ... ok
test substituter::http::tests::test_fetch_store_path_bad_host ... ok
test substituter::http::tests::test_build_id_to_debug_output_error ... ok
test substituter::http::tests::test_fetch_store_path_nominal ... FAILED
test substituter::http::tests::test_build_id_to_debug_output_nominal ... FAILED
test substituter::http::tests::test_fetch_store_path_missing ... FAILED
test substituter::http::tests::test_build_id_to_debug_output_missing ... FAILED
test cache::tests::spawn_cleanup_task ... ok
test debuginfod::test::test_source_missing_file_in_store_path ... ok
test substituter::file::test_fetch_store_path ... ok
test debuginfod::test::test_debuginfo_nominal ... ok
test debuginfod::test::test_source_explicit_store_path ... ok
test debuginfod::test::test_source_explicit_mangled_store_path ... ok
test debuginfod::test::test_executable_nominal ... ok
test debuginfod::test::test_source_in_archive_patched ... ok
test debuginfod::test::test_source_in_archive ... ok
test utils::test_touch_symlink ... ok
test substituter::file::test_build_id_to_debug_output ... ok
test utils::test_touch ... ok
test debuginfod::test::test_source_in_source_dir_patched ... ok
test debuginfod::test::test_source_in_source_dir ... ok

failures:

---- substituter::http::tests::test_fetch_store_path_nominal stdout ----
2025-10-22T22:24:32.993342Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: nixseparatedebuginfod2::substituter::http: new
2025-10-22T22:24:32.993960Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: hyper_util::client::legacy::pool: checkout waiting for idle connection: ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994139Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: reqwest::connect: starting new connection: http://127.0.0.1:39999/
2025-10-22T22:24:32.994253Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: hyper_util::client::legacy::connect::http: Http::connect; scheme=Some("http"), host=Some("127.0.0.1"), port=Some(Port(39999))
2025-10-22T22:24:32.994383Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: hyper_util::client::legacy::connect::http: connecting to 127.0.0.1:39999
2025-10-22T22:24:32.994532Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: hyper_util::client::legacy::connect::http: connect error for 127.0.0.1:39999: ConnectError("tcp connect error", Os { code: 111, kind: ConnectionRefused, message: "Connection refused" })
2025-10-22T22:24:32.994542Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: hyper_util::client::legacy::pool: checkout dropped for ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994589Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: reqwest::retry: shouldn't retry!
2025-10-22T22:24:32.994596Z ERROR query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: nixseparatedebuginfod2::substituter::http: error=connecting to http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo
2025-10-22T22:24:32.994630Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo}: nixseparatedebuginfod2::substituter::http: close time.busy=1.24ms time.idle=50.8µs

thread 'substituter::http::tests::test_fetch_store_path_nominal' panicked at src/substituter/http.rs:168:18:
called `Result::unwrap()` on an `Err` value: connecting to http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo

Caused by:
    0: error sending request for url (http://127.0.0.1:39999/2qw62845796lyx649ck67zbk04pv8xhf.narinfo)
    1: client error (Connect)
    2: tcp connect error
    3: Connection refused (os error 111)

---- substituter::http::tests::test_build_id_to_debug_output_nominal stdout ----
2025-10-22T22:24:32.993213Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: nixseparatedebuginfod2::substituter::http: new
2025-10-22T22:24:32.993975Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: hyper_util::client::legacy::pool: checkout waiting for idle connection: ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994144Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: reqwest::connect: starting new connection: http://127.0.0.1:39999/
2025-10-22T22:24:32.994259Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: hyper_util::client::legacy::connect::http: Http::connect; scheme=Some("http"), host=Some("127.0.0.1"), port=Some(Port(39999))
2025-10-22T22:24:32.994379Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: hyper_util::client::legacy::connect::http: connecting to 127.0.0.1:39999
2025-10-22T22:24:32.994538Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: hyper_util::client::legacy::connect::http: connect error for 127.0.0.1:39999: ConnectError("tcp connect error", Os { code: 111, kind: ConnectionRefused, message: "Connection refused" })
2025-10-22T22:24:32.994560Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: hyper_util::client::legacy::pool: checkout dropped for ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994592Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: reqwest::retry: shouldn't retry!
2025-10-22T22:24:32.994602Z ERROR query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: nixseparatedebuginfod2::substituter::http: error=connecting to http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7
2025-10-22T22:24:32.994636Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7}: nixseparatedebuginfod2::substituter::http: close time.busy=1.38ms time.idle=48.9µs

thread 'substituter::http::tests::test_build_id_to_debug_output_nominal' panicked at src/substituter/http.rs:225:18:
called `Result::unwrap()` on an `Err` value: connecting to http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7

Caused by:
    0: error sending request for url (http://127.0.0.1:39999/debuginfo/b87e34547e94f167f4b737f3a25955477a485cc7)
    1: client error (Connect)
    2: tcp connect error
    3: Connection refused (os error 111)

---- substituter::http::tests::test_fetch_store_path_missing stdout ----

thread '<unnamed>' panicked at src/test_utils.rs:93:47:
called `Result::unwrap()` on an `Err` value: Os { code: 98, kind: AddrInUse, message: "Address already in use" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
2025-10-22T22:24:32.993419Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: nixseparatedebuginfod2::substituter::http: new
2025-10-22T22:24:32.993967Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: hyper_util::client::legacy::pool: checkout waiting for idle connection: ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994139Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: reqwest::connect: starting new connection: http://127.0.0.1:39999/
2025-10-22T22:24:32.994257Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: hyper_util::client::legacy::connect::http: Http::connect; scheme=Some("http"), host=Some("127.0.0.1"), port=Some(Port(39999))
2025-10-22T22:24:32.994372Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: hyper_util::client::legacy::connect::http: connecting to 127.0.0.1:39999
2025-10-22T22:24:32.994546Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: hyper_util::client::legacy::connect::http: connect error for 127.0.0.1:39999: ConnectError("tcp connect error", Os { code: 111, kind: ConnectionRefused, message: "Connection refused" })
2025-10-22T22:24:32.994565Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: hyper_util::client::legacy::pool: checkout dropped for ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994587Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: reqwest::retry: shouldn't retry!
2025-10-22T22:24:32.994595Z ERROR query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: nixseparatedebuginfod2::substituter::http: error=connecting to http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo
2025-10-22T22:24:32.994628Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo}: nixseparatedebuginfod2::substituter::http: close time.busy=1.16ms time.idle=49.2µs

thread 'substituter::http::tests::test_fetch_store_path_missing' panicked at src/substituter/http.rs:190:18:
called `Result::unwrap()` on an `Err` value: connecting to http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo

Caused by:
    0: error sending request for url (http://127.0.0.1:39999/n11lk1q63oooooooooooooja1shs3yr7.narinfo)
    1: client error (Connect)
    2: tcp connect error
    3: Connection refused (os error 111)

---- substituter::http::tests::test_build_id_to_debug_output_missing stdout ----
2025-10-22T22:24:32.993658Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: nixseparatedebuginfod2::substituter::http: new
2025-10-22T22:24:32.993977Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: hyper_util::client::legacy::pool: checkout waiting for idle connection: ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994142Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: reqwest::connect: starting new connection: http://127.0.0.1:39999/
2025-10-22T22:24:32.994266Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: hyper_util::client::legacy::connect::http: Http::connect; scheme=Some("http"), host=Some("127.0.0.1"), port=Some(Port(39999))
2025-10-22T22:24:32.994365Z DEBUG query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: hyper_util::client::legacy::connect::http: connecting to 127.0.0.1:39999
2025-10-22T22:24:32.994543Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: hyper_util::client::legacy::connect::http: connect error for 127.0.0.1:39999: ConnectError("tcp connect error", Os { code: 111, kind: ConnectionRefused, message: "Connection refused" })
2025-10-22T22:24:32.994565Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: hyper_util::client::legacy::pool: checkout dropped for ("http", 127.0.0.1:39999)
2025-10-22T22:24:32.994589Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: reqwest::retry: shouldn't retry!
2025-10-22T22:24:32.994606Z ERROR query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: nixseparatedebuginfod2::substituter::http: error=connecting to http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293
2025-10-22T22:24:32.994629Z TRACE query{self=HttpSubstituter { url: "http://127.0.0.1:39999/" } url=http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293}: nixseparatedebuginfod2::substituter::http: close time.busy=930µs time.idle=41.3µs

thread 'substituter::http::tests::test_build_id_to_debug_output_missing' panicked at src/substituter/http.rs:250:18:
called `Result::unwrap()` on an `Err` value: connecting to http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293

Caused by:
    0: error sending request for url (http://127.0.0.1:39999/debuginfo/483bd7f7229bdb00000000000000e4f37e15c293)
    1: client error (Connect)
    2: tcp connect error
    3: Connection refused (os error 111)


failures:
    substituter::http::tests::test_build_id_to_debug_output_missing
    substituter::http::tests::test_build_id_to_debug_output_nominal
    substituter::http::tests::test_fetch_store_path_missing
    substituter::http::tests::test_fetch_store_path_nominal

test result: FAILED. 80 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.06s

error: test failed, to rerun pass `--bin nixseparatedebuginfod2`

```

From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Mon, 09 Nov 2026 16:25:16 +0000
Message-ID: <583850.c6745267365@nixpkgs.nixlore.dev>
In-Reply-To: <583850@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#issuecomment-6745267365
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the recent staging-next merge I had to rebuild it on my RPi5 and it failed:

a_huge_message_reads_back test fails in e2e_ai_sessions
```console
atuin> test rebuilding_the_index_reproduces_it ... ok
atuin>
atuin> failures:
atuin>
atuin> ---- a_huge_message_reads_back stdout ----
atuin>
atuin> thread 'a_huge_message_reads_back' (19410) panicked at crates/atuin/tests/common/ai.rs:87:25:
atuin> timed out waiting for session 01a1bf39-08d0-7368-8a2c-da2fa0f13cf3 to say [
rust_universal-hash> Running phase: installPhase
rust_universal-hash> Running phase: fixupPhase
rust_universal-hash> shrinking RPATHs of ELF executables and libraries in /nix/store/fm14jmryasc2aixjq59clnyxcsf2c617-rust_universal-hash-0.5.1
rust_universal-hash> checking for references to /build/ in /nix/store/fm14jmryasc2aixjq59clnyxcsf2c617-rust_universal-hash-0.5.1...
rust_universal-hash> patching script interpreter paths in /nix/store/fm14jmryasc2aixjq59clnyxcsf2c617-rust_universal-hash-0.5.1
rust_universal-hash> shrinking RPATHs of ELF executables and libraries in /nix/store/0ms3br7wzfzsarxq4ylg4qvj2pyl5xpx-rust_universal-hash-0.5.1-lib
rust_universal-hash> checking for references to /build/ in /nix/store/0ms3br7wzfzsarxq4ylg4qvj2pyl5xpx-rust_universal-hash-0.5.1-lib...
rust_universal-hash> patching script interpreter paths in /nix/store/0ms3br7wzfzsarxq4ylg4qvj2pyl5xpx-rust_universal-hash-0.5.1-lib
rust_universal-hash> stripping (with command strip and flags -S -p) in /nix/store/0ms3br7wzfzsarxq4ylg4qvj2pyl5xpx-rust_universal-hash-0.5.1-lib/lib
atuin>     "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx <many 'x'-es truncated> xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx please look into w01a1c110f6ff71349e8d530ee4019029",
atuin>     "all done with w01a1c110f6ff71349e8d531250662194",
atuin> ]: it says [
atuin>     "[not captured: took too long to redact]",
atuin>     "all done with w01a1c110f6ff71349e8d531250662194",
atuin> ]
atuin> daemon log:
atuin> 2026-11-09T16:07:56.803147Z  INFO atuin_daemon::service::socket_holder: listening on /tmp/atuin-e2e-qeFwXN/daemon.sock
atuin> 2026-11-09T16:07:56.845984Z  INFO atuin_daemon::daemon: starting component component="search"
atuin> 2026-11-09T16:07:56.846016Z  INFO atuin_daemon::components::search: search component started
atuin> 2026-11-09T16:07:56.847112Z  INFO atuin_client::settings::watcher: starting config file watcher: "/tmp/atuin-e2e-qeFwXN/.atuin/config.toml"
atuin> 2026-11-09T16:07:56.847495Z  INFO atuin_client::settings::watcher: config file watcher initialized for: "/tmp/atuin-e2e-qeFwXN/.atuin"
atuin> 2026-11-09T16:07:56.847664Z  INFO atuin_daemon::components::search: Loading history into search index; page size = 5000
atuin> 2026-11-09T16:07:56.848008Z  INFO atuin_daemon::components::search: History load complete; 0 unique commands indexed
atuin> 2026-11-09T16:07:56.848052Z  INFO atuin_daemon: config file watcher started
atuin> 2026-11-09T16:07:56.849555Z  INFO atuin_client::ai_session::store: ai-session watermarks were not made with this key: replaying all
atuin> 2026-11-09T16:07:56.850372Z  INFO atuin_daemon::session_capture::recovery: ai-session sidecar replayed replayed=0 restarted=0 elapsed=2.150922ms
atuin> 2026-11-09T16:07:56.850434Z  INFO atuin_daemon::session_capture: ai-session capture enabled=true
atuin>
atuin> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
atuin>
atuin>
atuin> failures:
atuin>     a_huge_message_reads_back
atuin>
atuin> test result: FAILED. 59 passed; 1 failed; 0 ignored; 0 measured; 37 filtered out; finished in 36.58s
atuin>
atuin> error: test failed, to rerun pass `-p atuin --test e2e_ai_sessions`
error: builder for '/nix/store/mada4pz2hkpsnfkyv47f4i4ngsc9q1d4-atuin-18.24.5.drv' failed with exit code 101
```
Edit: this patch wasn't applied properly on my side.

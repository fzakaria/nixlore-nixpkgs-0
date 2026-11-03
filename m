From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more timing sensitive tests
Date: Tue, 03 Nov 2026 12:01:52 +0000
Message-ID: <582602.c6603261850@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602#issuecomment-6603261850
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me one more test is failing:
```console
atuin> test a_huge_message_reads_back ... FAILED                                                                                                                                                                  
atuin>                                                                                                                                                                                                            
atuin> failures:                                                                                                                                                                                                  
atuin>                                                                                                                                                                                                            
atuin> ---- a_huge_message_reads_back stdout ----                                                                                                                                                                 
atuin>                                                                                                                                                                                                            
atuin> thread 'a_huge_message_reads_back' (21380) panicked at crates/atuin/tests/common/ai.rs:87:25:                                                                                                              
atuin> timed out waiting for session 01a1a13c-a46c-75c1-901b-c9ff56c6b4ac to say [                                                                                                                                
atuin>     "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx <many 'x'-es are truncated> xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx please look into w01a1a13ca467744a9d8cf50f4f2f4cba",
atuin>     "all done with w01a1a13ca467744a9d8cf513c0c69322",
atuin> ]: it says [
atuin>     "[not captured: took too long to redact]",
atuin>     "all done with w01a1a13ca467744a9d8cf513c0c69322",
atuin> ]
atuin> daemon log:
atuin> 2026-11-03T11:47:48.339712Z  INFO atuin_daemon::service::socket_holder: listening on /tmp/atuin-e2e-i8clrH/daemon.sock
atuin> 2026-11-03T11:47:48.388232Z  INFO atuin_daemon::daemon: starting component component="search"
atuin> 2026-11-03T11:47:48.388252Z  INFO atuin_daemon::components::search: search component started
atuin> 2026-11-03T11:47:48.389311Z  INFO atuin_client::settings::watcher: starting config file watcher: "/tmp/atuin-e2e-i8clrH/.atuin/config.toml"
atuin> 2026-11-03T11:47:48.389622Z  INFO atuin_client::settings::watcher: config file watcher initialized for: "/tmp/atuin-e2e-i8clrH/.atuin"
atuin> 2026-11-03T11:47:48.389735Z  INFO atuin_daemon::components::search: Loading history into search index; page size = 5000
atuin> 2026-11-03T11:47:48.389792Z  INFO atuin_daemon: config file watcher started
atuin> 2026-11-03T11:47:48.390246Z  INFO atuin_daemon::components::search: History load complete; 0 unique commands indexed
atuin> 2026-11-03T11:47:48.391103Z  INFO atuin_client::ai_session::store: ai-session watermarks were not made with this key: replaying all
atuin> 2026-11-03T11:47:48.392488Z  INFO atuin_daemon::session_capture::recovery: ai-session sidecar replayed replayed=0 restarted=0 elapsed=2.583529ms
atuin> 2026-11-03T11:47:48.392549Z  INFO atuin_daemon::session_capture: ai-session capture enabled=true
atuin>
atuin> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
atuin>
atuin>
atuin> failures:
atuin>     a_huge_message_reads_back
atuin>
atuin> test result: FAILED. 41 passed; 1 failed; 0 ignored; 0 measured; 26 filtered out; finished in 33.78s
atuin>
atuin> error: test failed, to rerun pass `-p atuin --test e2e_ai_sessions`
error: builder for '/nix/store/ilp9rkxm6ichb67z1chxsfr1qz2nx77k-atuin-18.24.4.drv' failed with exit code 101
```

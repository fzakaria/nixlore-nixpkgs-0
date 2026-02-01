From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nushell (mac)
Date: Sun, 01 Feb 2026 14:25:06 +0000
Message-ID: <485915.c3831125081@nixpkgs.nixlore.dev>
In-Reply-To: <485915@nixpkgs.nixlore.dev>
References: <485915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485915#issuecomment-3831125081
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible on my machine.
```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`
```
```text
nushell> test shell::pipeline::commands::internal::variable_scoping::access_variables_in_scopes ... ok(B
nushell> 
nushell> failures:
nushell> 
nushell> ---- shell::environment::env::path_is_a_list_in_repl stdout ----
nushell> === stderr
nushell> Error:   × I/O error: Operation not permitted (os error 1)
nushell> 
nushell> 
nushell> 
nushell> thread 'shell::environment::env::path_is_a_list_in_repl' (1832435) panicked at tests/shell/environment/env.rs:281:5:
nushell> assertion failed: actual.out.ends_with("path:list<string>")
nushell> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
nushell> 
nushell> 
nushell> failures:
nushell>     shell::environment::env::path_is_a_list_in_repl
nushell> 
nushell> test result: FAILED(B. 1577 passed; 1 failed; 27 ignored; 0 measured; 8 filtered out; finished in 107.14s
nushell> 
nushell> error: test failed, to rerun pass `--test main`
error: Cannot build '/nix/store/dqm7ynrpiijddh8cdrdw8awf0bnz5hgq-nushell-0.110.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/n8jk17ja4ybvv1ax65gwbgnh4qn9hdmw-nushell-0.110.0
       Last 25 log lines:
       > test shell::source_empty_file ... ok(B
       > test shell::pipeline::non_zero_exit_code_in_middle_of_pipeline_ignored ... ok(B
       > test shell::source_use_null ... ok(B
       > test shell::source_use_file_named_null ... ok(B
       > test shell::pipeline::commands::internal::variable_scoping::access_variables_in_scopes ... ok(B
       >
       > failures:
       >
       > ---- shell::environment::env::path_is_a_list_in_repl stdout ----
       > === stderr
       > Error:   × I/O error: Operation not permitted (os error 1)
       >
       >
       >
       > thread 'shell::environment::env::path_is_a_list_in_repl' (1832435) panicked at tests/shell/environment/env.rs:281:5:
       > assertion failed: actual.out.ends_with("path:list<string>")
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     shell::environment::env::path_is_a_list_in_repl
       >
       > test result: FAILED(B. 1577 passed; 1 failed; 27 ignored; 0 measured; 8 filtered out; finished in 107.14s
       >
       > error: test failed, to rerun pass `--test main`
       For full logs, run:
         nix log /nix/store/dqm7ynrpiijddh8cdrdw8awf0bnz5hgq-nushell-0.110.0.drv
error: Cannot build '/nix/store/s222l2h1qwn5amr44kb86h2ilrx50d8l-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cvvsfi941749vn1bq5i3j27wkbnh63hy-home-manager-applications
error: Cannot build '/nix/store/hlkq98v5dwcaj8pgnay2hhn19gqha803-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4rynry7207wbm7qbrs5xzlsjla6rdnlg-home-manager-fonts
error: Cannot build '/nix/store/ssqzj5azvqf85x56z22kbxmr2psry3j7-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bdql2l4js2wyhq8rhhjpffhsxm1ch4an-home-manager-path
error: Cannot build '/nix/store/ak8gq61vzrb3pac45cx2n66vl0ypqv83-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lbxv5snidgxfx7fd5c9vvky9i1m7zakh-home-manager-generation
error: Cannot build '/nix/store/kr73501c15a5ah557wrj4ppqlbn3pc05-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0d5gbrlf3csazb5pr2wfb9krp915hdg5-user-environment
error: Cannot build '/nix/store/yba3kmyvfybaa5vbg3gpj1qgnm4af8vm-activation-leonardlee.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/00by4drvnsgg4fvnlcxiiw6pq1q7xbqi-activation-leonardlee
❌ git+file:///Users/leonardlee/github/sheeeng/nix#darwinConfigurations
error: Cannot build '/nix/store/lnginarqgjq9ls9k9fiqd5gwizsc136c-darwin-system-26.05.0fc4e7a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m94l1f0974mz1c1zhq16yq8i0881zywq-darwin-system-26.05.0fc4e7a
┏━ Dependency Graph:
┃                ┌─ ⏵ nushell-0.110.0 ⏱ 17m52s
┃             ┌─ ⏸ home-manager-path
┃          ┌─ ⏸ hm_fontconfigconf.d10hmfonts.conf
┃       ┌─ ⏸ home-manager-files
┃    ┌─ ⏸ home-manager-generation
┃ ┌─ ⏸ activation
┃ ⏸ darwin-system-26.05.0fc4e7a
┣━━━ Builds            │ Downloads        │ Host                            
┃    ⏵ 1 │ ✔ 83 │      │     │      │     │ localhost                       
┃        │      │      │     │ ↓ 60 │     │ https://cache.nixos.org         
┗━ ∑ ⏵ 1 │ ✔ 83 │ ⏸ 19 │ ↓ 0 │ ↓ 60 │ ⏸ 0 │ Finished at 14:51:55 after 21m9s
```

From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: handlr-regex
Date: Thu, 01 Oct 2026 08:18:55 +0000
Message-ID: <568932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568932
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/81a3b1f4c056faee32dd1a52c66ee28515779aab#handlr-regex
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347327639

### Relevant log output

```console
handlr-regex> running 50 tests
handlr-regex> test apps::system::tests::get_handlers ... ok
handlr-regex> test apps::user::tests::mimeapps_duplicate_round_trip ... ok
handlr-regex> test cli::tests::test_show_notifications ... ok
handlr-regex> test apps::user::tests::mimeapps_anomalous_semicolons_round_trip ... ok
handlr-regex> test apps::user::tests::mimeapps_empty_entry_fallback ... ok
handlr-regex> test common::desktop_entry::tests::terminal_emulator ... ok
handlr-regex> test common::handler::tests::regex_handlers ... ok
handlr-regex> test apps::user::tests::mimeapps_empty_entry_round_trip ... ok
handlr-regex> test apps::user::tests::mimeapps_no_added_round_trip ... ok
handlr-regex> test apps::user::tests::mimeapps_sorted_round_trip ... ok
handlr-regex> test config::main_config::tests::complex_wildcard_mimes ... ok
handlr-regex> test common::path::tests::file_url ... ok
handlr-regex> test common::desktop_entry::tests::invalid_desktop_entries ... ok
handlr-regex> test common::desktop_entry::tests::complex_exec ... ok
handlr-regex> test apps::user::tests::mimeapps_no_default_round_trip ... ok
handlr-regex> test apps::user::tests::mimeapps_round_trip_with_deletion_and_re_addition ... ok
handlr-regex> test common::mime_types::tests::user_input ... ok
handlr-regex> test common::mime_types::tests::from_str ... ok
handlr-regex> test apps::user::tests::unset_handlers_expand_wildcards ... ok
handlr-regex> test common::table::tests::piped_output ... ok
handlr-regex> test apps::user::tests::remove_handlers_expand_wildcards ... ok
handlr-regex> test apps::user::tests::set_handlers_expand_wildcards ... ok
handlr-regex> test common::table::tests::terminal_output ... ok
handlr-regex> test common::desktop_entry::tests::terminal_application_command ... ok
handlr-regex> test apps::user::tests::add_handlers_expand_wildcards ... ok
handlr-regex> test cli::tests::test_autocomplete_mimes ... ok
handlr-regex> test common::mime_types::tests::from_path ... FAILED
handlr-regex> stored new snapshot /build/source/src/common/snapshots/handlr__common__path__tests__mime_table_piped.snap.new
handlr-regex> test common::path::tests::test_mime_table_piped ... FAILED
handlr-regex> stored new snapshot /build/source/src/common/snapshots/handlr__common__path__tests__mime_table_json.snap.new
handlr-regex> test common::path::tests::test_mime_table_json ... FAILED
handlr-regex> stored new snapshot /build/source/src/common/snapshots/handlr__common__path__tests__mime_table_terminal.snap.new
handlr-regex> test common::path::tests::mime_table_terminal ... FAILED
handlr-regex> test config::main_config::tests::override_selector ... ok
handlr-regex> test config::main_config::tests::dont_override_selector ... ok
handlr-regex> test config::main_config::tests::add_and_unset_handlers ... ok
handlr-regex> test config::main_config::tests::set_and_unset_handlers ... ok
handlr-regex> test config::main_config::tests::show_handler_json ... ok
handlr-regex> test config::main_config::tests::show_handler_json_terminal ... ok
handlr-regex> test config::main_config::tests::show_handler ... ok
handlr-regex> test config::main_config::tests::print_handlers_detailed ... ok
handlr-regex> test config::main_config::tests::print_handlers_detailed_json ... ok
handlr-regex> test config::main_config::tests::print_handlers_detailed_piped ... ok
handlr-regex> test config::main_config::tests::print_handlers_piped ... ok
handlr-regex> test config::main_config::tests::add_and_remove_handlers ... ok
handlr-regex> test config::main_config::tests::show_handler_terminal ... ok
handlr-regex> test config::main_config::tests::set_and_remove_handlers ... ok
handlr-regex> test config::main_config::tests::print_handlers_default ... ok
handlr-regex> test config::main_config::tests::wildcard_mimes ... ok
handlr-regex> test config::main_config::tests::print_handlers_json ... ok
handlr-regex> test config::main_config::tests::terminal_command_set ... ok
handlr-regex> test config::main_config::tests::terminal_command_fallback ... ok
handlr-regex> test config::main_config::tests::properly_assign_files_to_handlers ... ok
handlr-regex> 
handlr-regex> failures:
handlr-regex> 
handlr-regex> ---- common::mime_types::tests::from_path stdout ----
handlr-regex> 
handlr-regex> thread 'common::mime_types::tests::from_path' (4559) panicked at src/common/mime_types.rs:103:9:
handlr-regex> assertion `left == right` failed
handlr-regex>   left: "text/x-shellscript"
handlr-regex>  right: "application/x-shellscript"
handlr-regex> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
handlr-regex> 
handlr-regex> ---- common::path::tests::test_mime_table_piped stdout ----
handlr-regex> ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
handlr-regex> Snapshot file: src/common/snapshots/handlr__common__path__tests__mime_table_piped.snap
handlr-regex> Snapshot: mime_table_piped
handlr-regex> Source: src/common/path.rs:157
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> Expression: String::from_utf8(buffer)?
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> -old snapshot
handlr-regex> +new results
handlr-regex> ────────────┬───────────────────────────────────────────────────────────────────
handlr-regex>     0       │-path                                       	mime                     
handlr-regex>     1       │-tests/assets                               	inode/directory          
handlr-regex>     2       │-tests/assets/cat                           	application/x-shellscript
handlr-regex>     3       │-tests/assets/cmus.desktop                  	application/x-desktop    
handlr-regex>     4       │-tests/assets/empty.txt                     	text/plain               
handlr-regex>     5       │-tests/assets/no_html_tags.html             	text/html                
handlr-regex>     6       │-tests/assets/org.wezfurlong.wezterm.desktop	application/x-desktop    
handlr-regex>     7       │-tests/assets/p.html                        	text/html                
handlr-regex>     8       │-tests/assets/rust.vim                      	text/plain               
handlr-regex>     9       │-tests/assets/SettingsWidgetFdoSecrets.ui   	application/x-designer   
handlr-regex>    10       │-https://duckduckgo.com/                    	x-scheme-handler/https   
handlr-regex>    11       │-.                                          	inode/directory          
handlr-regex>           0 │+path                                       	mime                  
handlr-regex>           1 │+tests/assets                               	inode/directory       
handlr-regex>           2 │+tests/assets/cat                           	text/x-shellscript    
handlr-regex>           3 │+tests/assets/cmus.desktop                  	application/x-desktop 
handlr-regex>           4 │+tests/assets/empty.txt                     	text/plain            
handlr-regex>           5 │+tests/assets/no_html_tags.html             	text/html             
handlr-regex>           6 │+tests/assets/org.wezfurlong.wezterm.desktop	application/x-desktop 
handlr-regex>           7 │+tests/assets/p.html                        	text/html             
handlr-regex>           8 │+tests/assets/rust.vim                      	text/plain            
handlr-regex>           9 │+tests/assets/SettingsWidgetFdoSecrets.ui   	application/x-designer
handlr-regex>          10 │+https://duckduckgo.com/                    	x-scheme-handler/https
handlr-regex>          11 │+.                                          	inode/directory       
handlr-regex>    12    12 │ ../README.md                               	text/markdown
handlr-regex> ────────────┴───────────────────────────────────────────────────────────────────
handlr-regex> To update snapshots run `cargo insta review`
handlr-regex> Stopped on the first failure. Run `cargo insta test` to run all snapshots.
handlr-regex> 
handlr-regex> thread 'common::path::tests::test_mime_table_piped' (4565) panicked at /build/handlr-regex-0.13.0-vendor/source-registry-0/insta-1.43.1/src/runtime.rs:679:13:
handlr-regex> snapshot assertion for 'mime_table_piped' failed in line 157
handlr-regex> 
handlr-regex> ---- common::path::tests::test_mime_table_json stdout ----
handlr-regex> ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
handlr-regex> Snapshot file: src/common/snapshots/handlr__common__path__tests__mime_table_json.snap
handlr-regex> Snapshot: mime_table_json
handlr-regex> Source: src/common/path.rs:167
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> Expression: String::from_utf8(buffer)?
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> -old snapshot
handlr-regex> +new results
handlr-regex> ────────────┬───────────────────────────────────────────────────────────────────
handlr-regex>     0       │-[{"path":"tests/assets","mime":"inode/directory"},{"path":"tests/assets/cat","mime":"application/x-shellscript"},{"path":"tests/assets/cmus.desktop","mime":"application/x-desktop"},{"path":"tests/assets/empty.txt","mime":"text/plain"},{"path":"tests/assets/no_html_tags.html","mime":"text/html"},{"path":"tests/assets/org.wezfurlong.wezterm.desktop","mime":"application/x-desktop"},{"path":"tests/assets/p.html","mime":"text/html"},{"path":"tests/assets/rust.vim","mime":"text/plain"},{"path":"tests/assets/SettingsWidgetFdoSecrets.ui","mime":"application/x-designer"},{"path":"https://duckduckgo.com/","mime":"x-scheme-handler/https"},{"path":".","mime":"inode/directory"},{"path":"../README.md","mime":"text/markdown"}]
handlr-regex>           0 │+[{"path":"tests/assets","mime":"inode/directory"},{"path":"tests/assets/cat","mime":"text/x-shellscript"},{"path":"tests/assets/cmus.desktop","mime":"application/x-desktop"},{"path":"tests/assets/empty.txt","mime":"text/plain"},{"path":"tests/assets/no_html_tags.html","mime":"text/html"},{"path":"tests/assets/org.wezfurlong.wezterm.desktop","mime":"application/x-desktop"},{"path":"tests/assets/p.html","mime":"text/html"},{"path":"tests/assets/rust.vim","mime":"text/plain"},{"path":"tests/assets/SettingsWidgetFdoSecrets.ui","mime":"application/x-designer"},{"path":"https://duckduckgo.com/","mime":"x-scheme-handler/https"},{"path":".","mime":"inode/directory"},{"path":"../README.md","mime":"text/markdown"}]
handlr-regex> ────────────┴───────────────────────────────────────────────────────────────────
handlr-regex> To update snapshots run `cargo insta review`
handlr-regex> Stopped on the first failure. Run `cargo insta test` to run all snapshots.
handlr-regex> 
handlr-regex> thread 'common::path::tests::test_mime_table_json' (4564) panicked at /build/handlr-regex-0.13.0-vendor/source-registry-0/insta-1.43.1/src/runtime.rs:679:13:
handlr-regex> snapshot assertion for 'mime_table_json' failed in line 167
handlr-regex> 
handlr-regex> ---- common::path::tests::mime_table_terminal stdout ----
handlr-regex> ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
handlr-regex> Snapshot file: src/common/snapshots/handlr__common__path__tests__mime_table_terminal.snap
handlr-regex> Snapshot: mime_table_terminal
handlr-regex> Source: src/common/path.rs:149
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> Expression: String::from_utf8(buffer)?
handlr-regex> ────────────────────────────────────────────────────────────────────────────────
handlr-regex> -old snapshot
handlr-regex> +new results
handlr-regex> ────────────┬───────────────────────────────────────────────────────────────────
handlr-regex>     0       │-┌─────────────────────────────────────────────┬───────────────────────────┐
handlr-regex>     1       │-│␛[37m ␛[39m␛[37mpath␛[39m␛[37m                                       ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mmime␛[39m␛[37m                     ␛[39m␛[37m ␛[39m│␊
handlr-regex>     2       │-├─────────────────────────────────────────────┼───────────────────────────┤
handlr-regex>     3       │-│␛[40m ␛[49m␛[40mtests/assets␛[49m␛[40m                               ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40minode/directory␛[49m␛[40m          ␛[49m␛[40m ␛[49m│␊
handlr-regex>     4       │-│␛[37m ␛[39m␛[37mtests/assets/cat␛[39m␛[37m                           ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mapplication/x-shellscript␛[39m␛[37m ␛[39m│␊
handlr-regex>     5       │-│␛[40m ␛[49m␛[40mtests/assets/cmus.desktop␛[49m␛[40m                  ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mapplication/x-desktop␛[49m␛[40m    ␛[49m␛[40m ␛[49m│␊
handlr-regex>     6       │-│␛[37m ␛[39m␛[37mtests/assets/empty.txt␛[39m␛[37m                     ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/plain␛[39m␛[37m               ␛[39m␛[37m ␛[39m│␊
handlr-regex>     7       │-│␛[40m ␛[49m␛[40mtests/assets/no_html_tags.html␛[49m␛[40m             ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mtext/html␛[49m␛[40m                ␛[49m␛[40m ␛[49m│␊
handlr-regex>     8       │-│␛[37m ␛[39m␛[37mtests/assets/org.wezfurlong.wezterm.desktop␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mapplication/x-desktop␛[39m␛[37m    ␛[39m␛[37m ␛[39m│␊
handlr-regex>     9       │-│␛[40m ␛[49m␛[40mtests/assets/p.html␛[49m␛[40m                        ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mtext/html␛[49m␛[40m                ␛[49m␛[40m ␛[49m│␊
handlr-regex>    10       │-│␛[37m ␛[39m␛[37mtests/assets/rust.vim␛[39m␛[37m                      ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/plain␛[39m␛[37m               ␛[39m␛[37m ␛[39m│␊
handlr-regex>    11       │-│␛[40m ␛[49m␛[40mtests/assets/SettingsWidgetFdoSecrets.ui␛[49m␛[40m   ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mapplication/x-designer␛[49m␛[40m   ␛[49m␛[40m ␛[49m│␊
handlr-regex>    12       │-│␛[37m ␛[39m␛[37mhttps://duckduckgo.com/␛[39m␛[37m                    ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mx-scheme-handler/https␛[39m␛[37m   ␛[39m␛[37m ␛[39m│␊
handlr-regex>    13       │-│␛[40m ␛[49m␛[40m.␛[49m␛[40m                                          ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40minode/directory␛[49m␛[40m          ␛[49m␛[40m ␛[49m│␊
handlr-regex>    14       │-│␛[37m ␛[39m␛[37m../README.md␛[39m␛[37m                               ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/markdown␛[39m␛[37m            ␛[39m␛[37m ␛[39m│␊
handlr-regex>    15       │-└─────────────────────────────────────────────┴───────────────────────────┘
handlr-regex>           0 │+┌─────────────────────────────────────────────┬────────────────────────┐
handlr-regex>           1 │+│␛[37m ␛[39m␛[37mpath␛[39m␛[37m                                       ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mmime␛[39m␛[37m                  ␛[39m␛[37m ␛[39m│␊
handlr-regex>           2 │+├─────────────────────────────────────────────┼────────────────────────┤
handlr-regex>           3 │+│␛[40m ␛[49m␛[40mtests/assets␛[49m␛[40m                               ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40minode/directory␛[49m␛[40m       ␛[49m␛[40m ␛[49m│␊
handlr-regex>           4 │+│␛[37m ␛[39m␛[37mtests/assets/cat␛[39m␛[37m                           ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/x-shellscript␛[39m␛[37m    ␛[39m␛[37m ␛[39m│␊
handlr-regex>           5 │+│␛[40m ␛[49m␛[40mtests/assets/cmus.desktop␛[49m␛[40m                  ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mapplication/x-desktop␛[49m␛[40m ␛[49m␛[40m ␛[49m│␊
handlr-regex>           6 │+│␛[37m ␛[39m␛[37mtests/assets/empty.txt␛[39m␛[37m                     ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/plain␛[39m␛[37m            ␛[39m␛[37m ␛[39m│␊
handlr-regex>           7 │+│␛[40m ␛[49m␛[40mtests/assets/no_html_tags.html␛[49m␛[40m             ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mtext/html␛[49m␛[40m             ␛[49m␛[40m ␛[49m│␊
handlr-regex>           8 │+│␛[37m ␛[39m␛[37mtests/assets/org.wezfurlong.wezterm.desktop␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mapplication/x-desktop␛[39m␛[37m ␛[39m␛[37m ␛[39m│␊
handlr-regex>           9 │+│␛[40m ␛[49m␛[40mtests/assets/p.html␛[49m␛[40m                        ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mtext/html␛[49m␛[40m             ␛[49m␛[40m ␛[49m│␊
handlr-regex>          10 │+│␛[37m ␛[39m␛[37mtests/assets/rust.vim␛[39m␛[37m                      ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/plain␛[39m␛[37m            ␛[39m␛[37m ␛[39m│␊
handlr-regex>          11 │+│␛[40m ␛[49m␛[40mtests/assets/SettingsWidgetFdoSecrets.ui␛[49m␛[40m   ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40mapplication/x-designer␛[49m␛[40m ␛[49m│␊
handlr-regex>          12 │+│␛[37m ␛[39m␛[37mhttps://duckduckgo.com/␛[39m␛[37m                    ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mx-scheme-handler/https␛[39m␛[37m ␛[39m│␊
handlr-regex>          13 │+│␛[40m ␛[49m␛[40m.␛[49m␛[40m                                          ␛[49m␛[40m ␛[49m│␛[40m ␛[49m␛[40minode/directory␛[49m␛[40m       ␛[49m␛[40m ␛[49m│␊
handlr-regex>          14 │+│␛[37m ␛[39m␛[37m../README.md␛[39m␛[37m                               ␛[39m␛[37m ␛[39m│␛[37m ␛[39m␛[37mtext/markdown␛[39m␛[37m         ␛[39m␛[37m ␛[39m│␊
handlr-regex>          15 │+└─────────────────────────────────────────────┴────────────────────────┘
handlr-regex> ────────────┴───────────────────────────────────────────────────────────────────
handlr-regex> To update snapshots run `cargo insta review`
handlr-regex> Stopped on the first failure. Run `cargo insta test` to run all snapshots.
handlr-regex> 
handlr-regex> thread 'common::path::tests::mime_table_terminal' (4563) panicked at /build/handlr-regex-0.13.0-vendor/source-registry-0/insta-1.43.1/src/runtime.rs:679:13:
handlr-regex> snapshot assertion for 'mime_table_terminal' failed in line 149
handlr-regex> 
handlr-regex> 
handlr-regex> failures:
handlr-regex>     common::mime_types::tests::from_path
handlr-regex>     common::path::tests::mime_table_terminal
handlr-regex>     common::path::tests::test_mime_table_json
handlr-regex>     common::path::tests::test_mime_table_piped
handlr-regex> 
handlr-regex> test result: FAILED. 46 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.03s
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568932

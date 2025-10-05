From: "thesecretlifeofabunny" <thesecretlifeofabunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 06:39:55 +0000
Message-ID: <448617.c3368797417@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368797417
X-GitHub-Login: thesecretlifeofabunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried testing with this line and enabling greetd in my conf (https://github.com/thesecretlifeofabunny/NixOS-Desktop/commit/e70def98cfce09425bf11fd1bc658b098e3a80b2) and as soon as i rebuilt with $sudo nixos-rebuild switch --upgrade i got the flashing underscore. Here is the relevant output below. (ps. happy diwali <3)

Apologies I don't use the flake experimental feature, mostly another skill issue so I'm unable to use the flake version of this test at this current moment as mentioned above here https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368737123. I know I can do similar not using flakes but still learning that way.

I'm trying to work on my skill issues so I can help with documentation on the wiki and maybe pkgs one day. <3

logs ```Oct 04 23:30:49 nixos sudo[3733]: pam_unix(sudo:session): session closed for user root
Oct 04 23:30:49 nixos systemd[1]: getty@tty1.service: Consumed 135ms CPU time, 22.6M memory peak, 9.1M read from disk, 32K written to disk.
Oct 04 23:30:49 nixos systemd[1]: Stopped Getty on tty1.
Oct 04 23:30:49 nixos systemd[1]: getty@tty1.service: Deactivated successfully.
Oct 04 23:30:49 nixos pipewire[2946]: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
Oct 04 23:30:49 nixos pipewire[2946]: mod.x11-bell: X11 I/O error handler called on display :0
Oct 04 23:30:49 nixos systemd[1]: Import lastlog data into lastlog2 database was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/lastlog/lastlog2.db).
Oct 04 23:30:49 nixos systemd[1]: Stopping Getty on tty1...
Oct 04 23:30:49 nixos systemd[1]: Reached target Remote File Systems.
Oct 04 23:30:49 nixos polkitd[5283]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
Oct 04 23:30:49 nixos systemd[1]: Started Authorization Manager.
Oct 04 23:30:49 nixos polkitd[5283]: Finished loading, compiling and executing 3 rules
Oct 04 23:30:49 nixos polkitd[5283]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Oct 04 23:30:49 nixos polkitd[5283]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Oct 04 23:30:49 nixos polkitd[5283]: Loading rules from directory /usr/local/share/polkit-1/rules.d
Oct 04 23:30:49 nixos polkitd[5283]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Oct 04 23:30:49 nixos polkitd[5283]: Loading rules from directory /run/polkit-1/rules.d
Oct 04 23:30:49 nixos polkitd[5283]: Loading rules from directory /etc/polkit-1/rules.d
Oct 04 23:30:49 nixos polkitd[5283]: Started polkitd version 126
Oct 04 23:30:49 nixos systemd[1]: Starting Authorization Manager...
                                                     0: log_panics::Config::install_panic_hook::{{closure}}
                                                     1: std::panicking::rust_panic_with_hook
                                                     2: std::panicking::begin_panic_handler::{{closure}}
                                                     3: std::sys::backtrace::__rust_end_short_backtrace
                                                     4: __rustc::rust_begin_unwind
                                                     5: core::panicking::panic_fmt
                                                     6: core::result::unwrap_failed
                                                     7: cosmic_comp::config::Config::load
                                                     8: cosmic_comp::state::State::new
                                                     9: cosmic_comp::main
                                                    10: std::sys::backtrace::__rust_begin_short_backtrace
                                                    11: main
                                                    12: __libc_start_call_main
                                                    13: __libc_start_main_alias_1
                                                    14: _start
Oct 04 23:30:49 nixos cosmic-greeter[5434]:
Oct 04 23:30:49 nixos cosmic-greeter[5434]:   14: _start
Oct 04 23:30:49 nixos cosmic-greeter[5434]:   13: __libc_start_main_alias_1
Oct 04 23:30:49 nixos cosmic-greeter[5434]:   12: __libc_start_call_main
Oct 04 23:30:49 nixos cosmic-greeter[5434]:   11: main
Oct 04 23:30:49 nixos cosmic-greeter[5434]:   10: std::sys::backtrace::__rust_begin_short_backtrace
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    9: cosmic_comp::main
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    8: cosmic_comp::state::State::new
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    7: cosmic_comp::config::Config::load
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    6: core::result::unwrap_failed
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    5: core::panicking::panic_fmt
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    4: __rustc::rust_begin_unwind
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    3: std::sys::backtrace::__rust_end_short_backtrace
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    2: std::panicking::begin_panic_handler::{{closure}}
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    1: std::panicking::rust_panic_with_hook
Oct 04 23:30:49 nixos cosmic-greeter[5434]:    0: log_panics::Config::install_panic_hook::{{closure}}
Oct 04 23:30:49 nixos cosmic-greeter[5434]: 2025-10-05T06:30:49.758704Z ERROR panic: thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" })': src/config/mod.rs:172
Oct 04 23:30:49 nixos greetd[5426]: gkr-pam: gnome-keyring-daemon started properly
Oct 04 23:30:49 nixos systemd-logind[1990]: Removed session 3.
Oct 04 23:30:49 nixos systemd[1]: session-3.scope: Deactivated successfully.
Oct 04 23:30:49 nixos systemd[1]: Started Session 5 of User greeter.
Oct 04 23:30:49 nixos systemd-logind[1990]: New session 5 of user greeter.
Oct 04 23:30:49 nixos greetd[5426]: pam_unix(greetd:session): session opened for user greeter(uid=997) by stitch(uid=0)
Oct 04 23:30:49 nixos systemd[1]: Started greetd.service.
Oct 04 23:30:49 nixos systemd[1]: greetd.service: Scheduled restart job, restart counter is at 1.
Oct 04 23:30:49 nixos systemd[1]: greetd.service: Consumed 8ms CPU time, 7.3M memory peak, 5.5M read from disk.
Oct 04 23:30:49 nixos systemd[1]: greetd.service: Deactivated successfully.
Oct 04 23:30:49 nixos systemd-logind[1990]: Session 3 logged out. Waiting for processes to exit.
Oct 04 23:30:49 nixos greetd[5293]: error: check_children: greeter exited without creating a session
Oct 04 23:30:49 nixos greetd[5297]: pam_unix(greetd:session): session closed for user greeter
Oct 04 23:30:49 nixos .cosmic-comp-wrapped[5421]: thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" })': src/config/mod.rs:172
                                                     0: log_panics::Config::install_panic_hook::{{closure}}
                                                     1: std::panicking::rust_panic_with_hook
                                                     2: std::panicking::begin_panic_handler::{{closure}}
                                                     3: std::sys::backtrace::__rust_end_short_backtrace
                                                     4: __rustc::rust_begin_unwind
                                                     5: core::panicking::panic_fmt
                                                     6: core::result::unwrap_failed
                                                     7: cosmic_comp::config::Config::load
                                                     8: cosmic_comp::state::State::new
                                                     9: cosmic_comp::main
                                                    10: std::sys::backtrace::__rust_begin_short_backtrace
                                                    11: main
                                                    12: __libc_start_call_main
                                                    13: __libc_start_main_alias_1
                                                    14: _start
Oct 04 23:30:49 nixos cosmic-greeter[5421]:
Oct 04 23:30:49 nixos cosmic-greeter[5421]:   14: _start
Oct 04 23:30:49 nixos cosmic-greeter[5421]:   13: __libc_start_main_alias_1
Oct 04 23:30:49 nixos cosmic-greeter[5421]:   12: __libc_start_call_main
Oct 04 23:30:49 nixos cosmic-greeter[5421]:   11: main
Oct 04 23:30:49 nixos cosmic-greeter[5421]:   10: std::sys::backtrace::__rust_begin_short_backtrace
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    9: cosmic_comp::main
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    8: cosmic_comp::state::State::new
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    7: cosmic_comp::config::Config::load
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    6: core::result::unwrap_failed
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    5: core::panicking::panic_fmt
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    4: __rustc::rust_begin_unwind
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    3: std::sys::backtrace::__rust_end_short_backtrace
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    2: std::panicking::begin_panic_handler::{{closure}}
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    1: std::panicking::rust_panic_with_hook
Oct 04 23:30:49 nixos cosmic-greeter[5421]:    0: log_panics::Config::install_panic_hook::{{closure}}
Oct 04 23:30:49 nixos cosmic-greeter[5421]: 2025-10-05T06:30:49.622180Z ERROR panic: thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" })': src/config/mod.rs:172
Oct 04 23:30:49 nixos greetd[5297]: gkr-pam: gnome-keyring-daemon started properly
Oct 04 23:30:49 nixos systemd[1]: Started Session 3 of User greeter.
Oct 04 23:30:49 nixos systemd[5398]: Startup finished in 74ms.
Oct 04 23:30:49 nixos systemd[5398]: Reached target Main User Target.
Oct 04 23:30:49 nixos systemd[5398]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).```

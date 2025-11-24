From: "tomwrw" <tomwrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-comp: crash durring startup
Date: Mon, 24 Nov 2025 12:06:30 +0000
Message-ID: <464392.c3570473330@nixpkgs.nixlore.dev>
In-Reply-To: <464392@nixpkgs.nixlore.dev>
References: <464392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464392#issuecomment-3570473330
X-GitHub-Login: tomwrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am experiencing the same issue. Rebuilt this morning and I am login into a blinking terminal cursor instead of the GUI. Checking `journalctl -b -1 | grep cosmic` I got the following trace:
>
> ```
> Nov 24 12:34:19 fractal systemd[1]: Starting cosmic-greeter-daemon.service...
> Nov 24 12:34:20 fractal systemd[1]: Started cosmic-greeter-daemon.service.
> Nov 24 12:34:25 fractal greetd[1465]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=991) by (uid=0)
> Nov 24 12:34:25 fractal systemd-logind[932]: New session '1' of user 'cosmic-greeter' with class 'greeter' and type 'tty'.
> Nov 24 12:34:25 fractal (systemd)[1469]: pam_unix(systemd-user:session): session opened for user cosmi-greeter(uid=991) by (uid=0)
> Nov 24 12:34:25 fractal systemd-logind[932]: New session '2' of user 'cosmic-greeter' with class 'manager-early' and type 'unspecified'.
> Nov 24 12:34:25 fractal systemd[1]: Started Session 1 of User cosmic-greeter.
> Nov 24 12:34:25 fractal .cosmic-comp-wrapped[1497]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
> Nov 24 12:34:25 fractal .cosmic-comp-wrapped[1497]: Unable to become drm master, assuming unprivileged mode
> Nov 24 12:34:25 fractal .cosmic-comp-wrapped[1497]: thread 'main' panicked at 'Failed to load LibEGL: DlOpen { desc: "libEGL.so.1: cannot open shared object file: No such file or directory" }': /build/cosmic-comp-1.0.0-beta.6-vendor/smithay-0.7.0/src/backend/egl/ffi.rs:148
>                                                       17: cosmic_comp::backend::kms::device::init_egl
>                                                       18: cosmic_comp::backend::kms::device::<impl cosmic_comp::state::State>::device_added
>                                                       19: cosmic_comp::backend::kms::init_backend
>                                                       20: cosmic_comp::backend::init_backend_auto
>                                                       21: cosmic_comp::run
>                                                       22: cosmic_comp::main
> Nov 24 12:34:25 fractal .cosmic-comp-wrapped[1497]: Failed to restore previous state. Error: Invalid argument (os error 22)
> ```
Blinking cursor is exactly what I see. Also get the same journalctl output when I run `journalctl -b -1 | grep cosmic`.

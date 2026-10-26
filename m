From: "Zragnyyl" <Zragnyyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rog control center fails to open
Date: Mon, 26 Oct 2026 23:12:19 +0000
Message-ID: <578951.c6429529869@nixpkgs.nixlore.dev>
In-Reply-To: <578951@nixpkgs.nixlore.dev>
References: <578951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578951#issuecomment-6429529869
X-GitHub-Login: Zragnyyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. I dont have asus hardware so i cant reproduce exactly
>         do you think you could run
>         `RUST_BACKTRACE=1 rog-control-center` and  `systemctl status asusd`
>         And show the spots in your configuration file where they are, so i can get a better idea ^_^

sorry for being late i was doing sm other stuff

[zrag@nixos:~]$ RUST_BACKTRACE=1 rog-control-center
Could not get asusd version: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name is not activatable"), Msg { type: Error, serial: 4294967295, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 12, body: Str, fds: [] })
Is asusd.service running?

thread 'main' (5210) panicked at rog-control-center/src/main.rs:80:10:
called `Result::unwrap()` on an `Err` value: ()
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: rog_control_center::main::{{closure}}
   4: rog_control_center::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
Aborted                    (core dumped) RUST_BACKTRACE=1 rog-control-center

[zrag@nixos:~]$ systemctl status asusd
× asusd.service - ASUS Notebook Control
     Loaded: loaded (/etc/systemd/system/asusd.service; linked; preset: ignored)
     Active: failed (Result: start-limit-hit) since Mon 2026-10-26 17:08:27 CST; 3min 8s ago
 Invocation: 893196fbcbe14d9c82c6a243b0726c33
    Process: 1382 ExecStartPre=/nix/store/61685rbaxmpigwi3z23i33sv3jyfl70q-coreutils-9.11/bin/sleep 1 (code=exited,>
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.7M
        CPU: 8ms

Oct 26 17:08:27 nixos systemd[1]: asusd.service: Scheduled restart job, restart counter is at 5.
Oct 26 17:08:27 nixos systemd[1]: asusd.service: Start request repeated too quickly.
Oct 26 17:08:27 nixos systemd[1]: asusd.service: Failed with result 'start-limit-hit'.
Oct 26 17:08:27 nixos systemd[1]: Failed to start ASUS Notebook Control.
lines 1-14/14 (END)

idk if this is what you wanted

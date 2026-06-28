From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: fix fix pv 1.11.0 coredump due to setitimer
Date: Sun, 28 Jun 2026 09:33:28 +0000
Message-ID: <536223.r4587330601@nixpkgs.nixlore.dev>
In-Reply-To: <536223@nixpkgs.nixlore.dev>
References: <536223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536223#pullrequestreview-4587330601
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`@timer` contains other syscalls besides `setitimer`:
```console
$ systemd-analyze syscall-filter @timer
@timer
    # Schedule operations by time
    alarm
    getitimer
    setitimer
    timer_create
    timer_delete
    timer_getoverrun
    timer_gettime
    timer_gettime64
    timer_settime
    timer_settime64
    timerfd_create
    timerfd_gettime
    timerfd_gettime64
    timerfd_settime
    timerfd_settime64
    times
```
But it's likely overkill to filter at the syscall level, so reallowing `@timer` sounds like the best way forward.
Thanks for tackling this issue!

Reviewed-by: ju1m <ju1m@users.noreply.github.com>

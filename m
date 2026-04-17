From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Fri, 17 Apr 2026 13:37:37 +0000
Message-ID: <506696.c4268431631@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4268431631
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

One thing i still don't understand however, is the original thing: why one needs to explicitly add `mbind` to the list of allowed syscalls (as it is now [done in unstable](https://github.com/NixOS/nixpkgs/blob/4bd9165a9165d7b5e33ae57f3eecbcb28fb231c9/nixos/modules/services/audio/music-assistant.nix#L180), as you pointed out) when it is already part of the predefined system call set `@resources` on 25.11, as shown by 
`systemd-analyze syscall-filter @resources`:
```
@resources
    # Alter resource settings
    ioprio_set
    mbind
    migrate_pages
    move_pages
    nice
    sched_setaffinity
    sched_setattr
    sched_setparam
    sched_setscheduler
    set_mempolicy
    set_mempolicy_home_node
    setpriority
    setrlimit
```

It also doesn't make sense that splitting `SystemCallFilter = ~@privileged @resources` on two lines makes `mbind` be allowed, when [systemd.exec(5) says](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#System%20Call%20Filtering)
> `SystemCallFilter=`
> Takes a space-separated list of system call names or system call groups

`mbind` should be allowed in the first place.

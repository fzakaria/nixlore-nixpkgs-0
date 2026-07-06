From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: thunderbird-unwrapped (aarch64-linux)
Date: Mon, 06 Jul 2026 13:05:44 +0000
Message-ID: <538938.c4893118607@nixpkgs.nixlore.dev>
In-Reply-To: <538938@nixpkgs.nixlore.dev>
References: <538938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538938#issuecomment-4893118607
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > error: linker command failed with exit code 137
> 
> OOM killer. You need really lots of RAM to perform the build. (and lots of time, too.)

You are right, of course:

```
$ journalctl -b -g oom
Mar 17 20:55:52 draakje dbus-daemon[281]: dbus[281]: Unknown username "systemd-oom" in message bus configuration file
Jul 06 12:31:56 draakje systemd[1]: Listening on Userspace Out-Of-Memory (OOM) Killer Socket.
Jul 06 12:31:56 draakje systemd[1]: Starting Userspace Out-Of-Memory (OOM) Killer...
Jul 06 12:31:56 draakje systemd[1]: Started Userspace Out-Of-Memory (OOM) Killer.
Jul 06 13:31:40 draakje kernel: systemd invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Jul 06 13:31:40 draakje systemd[1]: nix-daemon.service: The kernel OOM killer killed some processes in this unit.
Jul 06 13:31:40 draakje kernel:  oom_kill_process+0x238/0x2c8
Jul 06 13:31:40 draakje kernel: [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
Jul 06 13:31:40 draakje kernel: [    603]   996   603     4036      258      257        1         0    77824       16          -900 systemd-oomd
Jul 06 13:31:40 draakje kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/system.slice/nix-daemon.service,task=ld.lld,pid=87711,uid=30001
Jul 06 13:31:40 draakje kernel: Out of memory: Killed process 87711 (ld.lld) total-vm:34629112kB, anon-rss:27151816kB, file-rss:4kB, shmem-rss:0kB, UID:30001 pgtables:66052kB oom_score_adj:0
Jul 06 13:31:44 draakje kernel: oom_reaper: reaped process 87711 (ld.lld), now anon-rss:0kB, file-rss:0kB, shmem-rss:0kB
Jul 06 13:42:28 draakje systemd[1]: system.slice: The kernel OOM killer killed some processes in this unit.
```

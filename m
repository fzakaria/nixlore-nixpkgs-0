From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.38.0 -> 1.39.0
Date: Wed, 03 Dec 2025 19:46:17 +0000
Message-ID: <467070.c3608560271@nixpkgs.nixlore.dev>
In-Reply-To: <467070@nixpkgs.nixlore.dev>
References: <467070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467070#issuecomment-3608560271
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone an idea?

The version fails for me on aarch64 with 

```
Dez 03 20:42:38 watchtower systemd[1]: Starting VictoriaLogs logs database...
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:12        build version: 1.39.0
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:13        command-line flags
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:20          -httpAuth.password="secret"
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:20          -httpAuth.username="vl"
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:20          -httpListenAddr="localhost:9428"
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/logger/flag.go:20          -storageDataPath="/var/lib/victorialogs"
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaLogs/app/victoria-logs/main.go:43        starting VictoriaLogs at "[localhost:9428]"...
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.989Z        info        VictoriaLogs/app/vlstorage/main.go:141        opening storage at -storageDataPath=/var/lib/victorialogs
Dez 03 20:42:38 watchtower victoria-logs[474319]: 2025-12-03T19:42:38.992Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/memory/memory.go:42        limiting caches to 15079447756 bytes, leaving 10052965172 b>
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.163Z        info        VictoriaLogs/app/vlstorage/main.go:147        successfully opened storage in 0.174 seconds; smallParts: 175; bigParts: 0; smallPartBlocks: 10>
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.163Z        info        VictoriaLogs/app/victoria-logs/main.go:55        started VictoriaLogs in 0.174 seconds; see https://docs.victoriametrics.com/victorialogs/
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.164Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/httpserver/httpserver.go:145        started server at http://127.0.0.1:9428/
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.164Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/httpserver/httpserver.go:147        pprof handlers are exposed at http://127.0.0.1:942>
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.255Z        warn        VictoriaLogs/lib/logstorage/storage.go:1100        skipping log entry with too small timestamp=2025-11-22T21:24:12.224429Z; it must be bigger>
Dez 03 20:42:39 watchtower victoria-logs[474319]: 2025-12-03T19:42:39.255Z        warn        VictoriaLogs/lib/logstorage/storage.go:1100        skipping log entry with too small timestamp=2025-11-22T21:24:12.33532Z; it must be bigger >
Dez 03 20:42:40 watchtower systemd[1]: victorialogs.service: Main process exited, code=dumped, status=31/SYS
Dez 03 20:44:09 watchtower systemd[1]: victorialogs.service: start-post operation timed out. Terminating.
Dez 03 20:44:09 watchtower systemd[1]: victorialogs.service: Control process exited, code=killed, status=15/TERM
Dez 03 20:44:09 watchtower systemd[1]: victorialogs.service: Failed with result 'core-dump'.
```

and yet i dont understand why.

vlagent interestingly works fine.

According 
```
Dez 03 21:46:07 watchtower victoria-logs[8223]: 2025-12-03T20:46:07.645Z        info        VictoriaMetrics@v0.0.0-20251126195227-50fc48ac476b/lib/httpserver/httpserver.go:147        pprof handlers are exposed at http://127.0.0.1:9428/debug/pprof/
Dez 03 21:46:08 watchtower systemd[1]: Started VictoriaLogs logs database.
Dez 03 21:46:09 watchtower audit[8223]: SECCOMP auid=4294967295 uid=65044 gid=65044 ses=4294967295 pid=8223 comm="victoria-logs" exe="/nix/store/5l4zfxs441mk0ya40r4mpyz04h5q550l-VictoriaLogs-1.39.0/bin/victoria-logs" sig=31 arch=c00000b7 syscall=232 compat=0 ip=0x13180 code=0x80000000
Dez 03 21:46:09 watchtower kernel: audit: type=1326 audit(1764794769.815:19): auid=4294967295 uid=65044 gid=65044 ses=4294967295 pid=8223 comm="victoria-logs" exe="/nix/store/5l4zfxs441mk0ya40r4mpyz04h5q550l-VictoriaLogs-1.39.0/bin/victoria-logs" sig=31 arch=c00000b7 syscall=232 compat=0 ip=0x13180 code=0x80000000
Dez 03 21:46:09 watchtower systemd-coredump[8249]: Process 8223 (victoria-logs) of user 65044 terminated abnormally with signal 31/SYS, processing...
Dez 03 21:46:09 watchtower systemd[1]: Started Process Core Dump (PID 8249/UID 0).
Dez 03 21:46:10 watchtower systemd-coredump[8250]: [🡕] Process 8223 (victoria-logs) of user 65044 dumped core.
                                                   
                                                   Stack trace of thread 8232:
                                                   #0  0x0000000000013180 n/a (n/a + 0x0)
                                                   #1  0x00000000000c8e40 n/a (n/a + 0x0)
                                                   #2  0x00000000000c8ea0 n/a (n/a + 0x0)
                                                   #3  0x00000000000c9810 n/a (n/a + 0x0)
                                                   #4  0x00000000003707b8 n/a (n/a + 0x0)
                                                   #5  0x0000000000371d88 n/a (n/a + 0x0)

```
i'd say we are core dumping when calling sys-call 232 (epoll_wait), tho i am confused as that should be included in `@system-service` and thus it should be allowed.

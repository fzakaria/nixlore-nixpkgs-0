From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 06:20:56 +0000
Message-ID: <432251.c3216391926@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216391926
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without the filters I get this:
```
> journalctl --boot=0 | grep 'var-run-watch'
Aug 23 08:20:10 gaming audit: CONFIG_CHANGE auid=4294967295 ses=4294967295 op=add_rule key="var-run-watch" list=4 res=1
Aug 23 08:20:11 gaming audit[1560]: SYSCALL arch=c000003e syscall=257 success=yes exit=5 a0=7 a1=55f51e66dfb0 a2=2a0000 a3=0 items=1 ppid=1 pid=1560 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd-tmpfile" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/bin/systemd-tmpfiles" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1560]: SYSCALL arch=c000003e syscall=257 success=yes exit=8 a0=ffffff9c a1=7ffc2d201310 a2=280100 a3=0 items=1 ppid=1 pid=1560 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd-tmpfile" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/bin/systemd-tmpfiles" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1560]: SYSCALL arch=c000003e syscall=257 success=yes exit=5 a0=7 a1=55f51e66dfb0 a2=2a0000 a3=0 items=1 ppid=1 pid=1560 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd-tmpfile" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/bin/systemd-tmpfiles" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1560]: SYSCALL arch=c000003e syscall=257 success=yes exit=8 a0=ffffff9c a1=7ffc2d201490 a2=280100 a3=0 items=1 ppid=1 pid=1560 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd-tmpfile" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/bin/systemd-tmpfiles" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1560]: SYSCALL arch=c000003e syscall=257 success=yes exit=4 a0=7 a1=55f51e675150 a2=2a0000 a3=0 items=1 ppid=1 pid=1560 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd-tmpfile" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/bin/systemd-tmpfiles" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1]: SYSCALL arch=c000003e syscall=267 success=no exit=-22 a0=ffffff9c a1=7f49fa78b5c8 a2=562b70efe760 a3=1000 items=1 ppid=0 pid=1 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="systemd" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1576]: SYSCALL arch=c000003e syscall=83 success=no exit=-30 a0=7ffd71d37600 a1=1ff a2=e a3=55f069d0061b items=1 ppid=1 pid=1576 auid=4294967295 uid=994 gid=995 euid=994 suid=994 fsuid=994 egid=995 sgid=995 fsgid=995 tty=(none) ses=4294967295 comm="nsncd" exe="/nix/store/zk7kd2gpvl6f30pmj2z9dgv1ci961p6q-nsncd-1.5.2/bin/nsncd" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1607]: SYSCALL arch=c000003e syscall=83 success=no exit=-30 a0=7ffcd482d390 a1=1ff a2=e a3=56212b64561b items=1 ppid=1 pid=1607 auid=4294967295 uid=994 gid=995 euid=994 suid=994 fsuid=994 egid=995 sgid=995 fsgid=995 tty=(none) ses=4294967295 comm="nsncd" exe="/nix/store/zk7kd2gpvl6f30pmj2z9dgv1ci961p6q-nsncd-1.5.2/bin/nsncd" key="var-run-watch"
Aug 23 08:20:11 gaming audit[1680]: SYSCALL arch=c000003e syscall=83 success=yes exit=0 a0=6bf746 a1=1ed a2=0 a3=0 items=2 ppid=1 pid=1680 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="NetworkManager" exe="/nix/store/q85gwl10dl7lg9v9j5bj70fdgzhw1klw-networkmanager-1.52.1/bin/NetworkManager" key="var-run-watch"
Aug 23 08:20:12 gaming audit[1871]: SYSCALL arch=c000003e syscall=83 success=no exit=-17 a0=45428e a1=1ed a2=7ffcaa81bca8 a3=0 items=1 ppid=1 pid=1871 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="gdm" exe="/nix/store/2s3hn7hrlkmpj4x6mxs01nvhvxsm4xbq-gdm-48.0/bin/gdm" key="var-run-watch"
Aug 23 08:20:12 gaming audit[1884]: SYSCALL arch=c000003e syscall=267 success=no exit=-22 a0=ffffff9c a1=7fe2db58b5c8 a2=5557f35a2e90 a3=1000 items=1 ppid=1 pid=1884 auid=1000 uid=1000 gid=100 euid=1000 suid=1000 fsuid=1000 egid=100 sgid=100 fsgid=100 tty=(none) ses=2 comm="systemd" exe="/nix/store/wq3ivni0plh7g8xl3my8qr9llh4dy7q4-systemd-257.6/lib/systemd/systemd" key="var-run-watch"
Aug 23 08:20:14 gaming audit[2346]: SYSCALL arch=c000003e syscall=254 success=no exit=-13 a0=4 a1=7f756d8ee033 a2=100 a3=0 items=1 ppid=1884 pid=2346 auid=1000 uid=1000 gid=100 euid=1000 suid=1000 fsuid=1000 egid=100 sgid=100 fsgid=100 tty=(none) ses=2 comm=".gvfs-afc-volum" exe="/nix/store/qka8ay8s2027br078cgmn2p4z1prqb1c-gvfs-1.57.2/libexec/.gvfs-afc-volume-monitor-wrapped" key="var-run-watch"
```

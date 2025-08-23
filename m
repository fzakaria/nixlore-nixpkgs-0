From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 08:00:47 +0000
Message-ID: <432251.c3216551058@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216551058
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
time->Sat Aug 23 09:47:34 2025
type=PROCTITLE msg=audit(1755935254.612:312): proctitle=2F6E69782F73746F72652F71383567776C3130646C376C673976396A35626A37306664677A6877316B6C772D6E6574776F726B6D616E616765722D312E35322E312F7362696E2F4E6574776F726B4D616E61676572002D2D6E6F2D6461656D6F6E
type=PATH msg=audit(1755935254.612:312): item=1 name="/var/run/NetworkManager" inode=101977872 dev=fe:03 mode=040755 ouid=0 ogid=0 rdev=00:00 nametype=CREATE cap_fp=0 cap_fi=0 cap_fe=0 cap_fver=0 cap_frootid=0
type=PATH msg=audit(1755935254.612:312): item=0 name="/var/run/" inode=101977843 dev=fe:03 mode=040711 ouid=0 ogid=0 rdev=00:00 nametype=PARENT cap_fp=0 cap_fi=0 cap_fe=0 cap_fver=0 cap_frootid=0
type=CWD msg=audit(1755935254.612:312): cwd="/"
type=SYSCALL msg=audit(1755935254.612:312): arch=c000003e syscall=83 success=yes exit=0 a0=6bf746 a1=1ed a2=0 a3=0 items=2 ppid=1 pid=1688 auid=4294967295 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=(none) ses=4294967295 comm="NetworkManager" exe="/nix/store/q85gwl10dl7lg9v9j5bj70fdgzhw1klw-networkmanager-1.52.1/bin/NetworkManager" key="var-run-watch"
```

So it *looks like* NM does syscall 83 with path `/var/run` (which is `mkdir` on `x86_64-linux`, see https://github.com/linux-audit/audit-userspace/blob/d0447a1baef6ba145c865cc4beda6d45af8f65bd/lib/x86_64_table.h#L106) and succeeds. I am confused though, because it runs *after* `systemd-tmpfiles`. If NM were to ignore what was already there, then it'd explode for basically all other users too, and replacing the directory with a symlink manually wouldn't fix it.

From: "marwing" <marwing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: update /etc/zfs/zed.d symlinks
Date: Mon, 19 Jan 2026 19:54:49 +0000
Message-ID: <474860.c3769909945@nixpkgs.nixlore.dev>
In-Reply-To: <474860@nixpkgs.nixlore.dev>
References: <474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474860#issuecomment-3769909945
X-GitHub-Login: marwing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke zedlets for me. Both `all-syslog.sh` and `scrub_finish-notify.sh` fail consistently (and likely most others would as well). After a bit of manual debugging I was able to confirm that they complain about `zed-functions.sh` missing and manually adding
```nix
environment.etc."zfs/zed.d/zed-functions.sh".source = "${config.boot.zfs.package}/etc/zfs/zed.d/zed-functions.sh";
```
fixes it.

Error trace:
```
+ '[' -f /etc/zfs/zed.d/zed.rc ']'
+ . /etc/zfs/zed.d/zed.rc
++ PATH=/nix/store/774mcmbwk3rq9lwvgva6z8ivsrirqkfw-zfs-user-2.3.5/bin:/nix/store/843ahdalwl120986c7ilk5q1c47biyap-coreutils-9.8/bin:/nix/store/pn5kixc55gmkdpbb3i5r1h0zgjdnwn7x-curl-8.17.0-bin/bin:/nix/store/r7sflx3chwxcq2k3qhj23vs9ncbf791q-gawk-5.3.2/bin:/nix/store/8k346zbc6a05mya3j2lqd0shdinxd7s3-gnugrep-3.12/bin:/nix/store/8zwvb1qn84dzl6z798qqsrqpbf0yk1xr-gnused-4.9/bin:/nix/store/mkgzms53qyw0n6chpj32np46sybffniy-hostname-debian-3.25/bin:/nix/store/s157vwvkw6i69fbn89hhd4dmni9nc8p0-util-linux-2.41.2-bin/bin
++ ZED_EMAIL_ADDR=root
++ ZED_EMAIL_OPTS=@ADDRESS@
++ ZED_EMAIL_PROG=/run/wrappers/bin/sendmail
++ ZED_NOTIFY_VERBOSE=1
+ . /etc/zfs/zed.d/zed-functions.sh
/etc/zfs/zed.d/all-syslog.sh: line 16: /etc/zfs/zed.d/zed-functions.sh: No such file or directory
```

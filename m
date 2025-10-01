From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: compile with systemd support flag
Date: Wed, 01 Oct 2025 16:45:00 +0000
Message-ID: <440226.c3357246384@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226#issuecomment-3357246384
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just had a short glance over the patch and noticed something odd so I compared it with upstream.

Good catch! I'm going to switch this over to `fetchpatch2` and include another patch that gets everything to apply cleanly.

Fixed in 0bb5395447bbff472f8a7689d134c8d21da3e04e

```
result/lib/systemd/system/rbdmap.service
[Unit]
Description=Map RBD devices
After=network-online.target ceph.target
Before=remote-fs-pre.target
Wants=network-online.target remote-fs-pre.target ceph.target

[Service]
EnvironmentFile=-/etc/sysconfig/ceph
Environment=RBDMAPFILE=/etc/ceph/rbdmap
Type=oneshot
RemainAfterExit=yes
ExecStart=/nix/store/v6wg7bn7kqng5q9sdfr686b3xk9zmlm0-ceph-19.2.3/bin/rbdmap map
ExecReload=/nix/store/v6wg7bn7kqng5q9sdfr686b3xk9zmlm0-ceph-19.2.3/bin/rbdmap map
ExecStop=/nix/store/v6wg7bn7kqng5q9sdfr686b3xk9zmlm0-ceph-19.2.3/bin/rbdmap unmap-all

[Install]
WantedBy=multi-user.target
```

I also did find one more bug in `ceph-volume@.service`, but I'm working to get [that fixed upstream](https://github.com/ceph/ceph/pull/65725).

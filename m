From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 257.7 -> 257.8
Date: Fri, 08 Aug 2025 16:50:50 +0000
Message-ID: <431789.c3168689135@nixpkgs.nixlore.dev>
In-Reply-To: <431789@nixpkgs.nixlore.dev>
References: <431789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431789#issuecomment-3168689135
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i ran all VM tests. Most look fine, but `openvpn` and `linuxPackages.zfs_2_3` have failing builds, the zfs *probably* not because of systemd here (`checking whether the C compiler works... no`, though it does have systemd integration. Needs some digging). Most of the tests passed, with the following stalling for me:
```
┃ ⏵ vm-test-run-systemd-repart-after-initrd ⏱ 38m27s
┃ ⏵ vm-test-run-systemd-networkd-dhcpserver ⏱ 38m55s
┃ ⏵ vm-test-run-systemd-machinectl ⏱ 38m55s
┃ ⏵ vm-test-run-systemd-journal ⏱ 38m56s
┃ ⏵ vm-test-run-systemd-journal-gateway ⏱ 38m56s
┃ ⏵ vm-test-run-systemd-initrd-vconsole ⏱ 38m56s
┃ ⏵ vm-test-run-systemd-confinement ⏱ 38m56s
```

Some of those stalled tests (such as the journal tests) actually failed on re-running them.

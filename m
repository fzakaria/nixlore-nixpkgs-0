From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/nixos-containers: malformed characters for IPv6 address
Date: Thu, 20 Aug 2026 19:38:29 +0000
Message-ID: <530543.c5360791279@nixpkgs.nixlore.dev>
In-Reply-To: <530543@nixpkgs.nixlore.dev>
References: <530543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530543#issuecomment-5360791279
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it is now, setting `localAddress6` to a string without `/` stores it in the networkd config with a `/32` prefix length, which is definitely wrong

You sure? My containers all have "/32" (or "/128" for IPv6) and work perfectly fine.

See for yourself
[root@mailserver:~]#  ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute
       valid_lft forever preferred_lft forever
2: eth0@if19: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 1e:2f:14:4a:6a:4d brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 192.168.100.12/32 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fd::c0a8:640c/128 scope global nodad
       valid_lft forever preferred_lft forever
    inet6 fe80::1c2f:14ff:fe4a:6a4d/64 scope link proto kernel_ll
       valid_lft forever preferred_lft forever

[root@mailserver:~]#  ip -6 r
fd::c0a8:640b dev eth0 metric 1024 pref medium
fd::c0a8:640c dev eth0 proto kernel metric 256 pref medium
fe80::/64 dev eth0 proto kernel metric 256 pref medium
default via fd::c0a8:640b dev eth0 metric 1024 pref medium

[root@mailserver:~]#  ip r
default via 192.168.100.11 dev eth0
192.168.100.11 dev eth0 scope link

fd::c0a8:640c is fd::192.168.100.12 after getting set. My config only contains the later form.

From: "sojsauz" <sojsauz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stevenblack-blocklist: entry "fe80::1%lo0 localhost" crashes dnsmasq, breaking DHCP on libvirt networks
Date: Mon, 01 Jun 2026 20:16:32 +0000
Message-ID: <525573.c4596143454@nixpkgs.nixlore.dev>
In-Reply-To: <525573@nixpkgs.nixlore.dev>
References: <525573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525573#issuecomment-4596143454
X-GitHub-Login: sojsauz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think the issue is even weirder, in my case, dnsmasq gets aborted.

I was able to reproduce this as well.

I did some testing and found that it's caused by (or that at least one possible cause is) domain lengths >= 50.

```sh
$ cat ./test1
123.123.123.123 aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.com # 49 chars

$ nix run "nixpkgs#dnsmasq" -- -d -p 1234 -h -H ./test1
dnsmasq: started, version 2.92rel2 cachesize 150
dnsmasq: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth DNSSEC loop-detect inotify dumpfile
dnsmasq: reading /etc/resolv.conf
dnsmasq: using nameserver 9.9.9.9#53
dnsmasq: using nameserver 2620:fe::fe#53
dnsmasq: using nameserver 1.1.1.1#53
dnsmasq: using nameserver 2606:4700:4700::1111#53
dnsmasq: read ./test1 - 1 names

$ cat ./test2
123.123.123.123 aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.com # 50 chars

$ nix run "nixpkgs#dnsmasq" -- -d -p 1234 -h -H ./test2
dnsmasq: started, version 2.92rel2 cachesize 150
dnsmasq: compile time options: IPv6 GNU-getopt DBus no-UBus no-i18n IDN DHCP DHCPv6 no-Lua TFTP conntrack ipset nftset auth DNSSEC loop-detect inotify dumpfile
dnsmasq: reading /etc/resolv.conf
dnsmasq: using nameserver 9.9.9.9#53
dnsmasq: using nameserver 2620:fe::fe#53
dnsmasq: using nameserver 1.1.1.1#53
dnsmasq: using nameserver 2606:4700:4700::1111#53
*** buffer overflow detected ***: terminated
Aborted                    (core dumped) nix run "nixpkgs#dnsmasq" -- -d -p 1234 -h -H ./test2
```

There's also the following in the dnsmasq source (src/config.h), the usage of which might be related, but I haven't looked much into it.

```c
#define SMALLDNAME 50 /* most domain names are smaller than this */
```

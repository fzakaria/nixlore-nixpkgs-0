From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntp: incorrect default ntpd configuration with four pool entries
Date: Fri, 07 Nov 2025 11:50:28 +0000
Message-ID: <459218.c3502115123@nixpkgs.nixlore.dev>
In-Reply-To: <459218@nixpkgs.nixlore.dev>
References: <459218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459218#issuecomment-3502115123
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems incorrect, as it subscribes the ntp server to essentially the same pool four times.

It doesn't. These DNS records return different IP addresses, as shown by even your own output:

```
0.nixos.pool.ntp.org has address 85.195.200.187
0.nixos.pool.ntp.org has address 212.25.15.128
0.nixos.pool.ntp.org has address 193.134.29.11
0.nixos.pool.ntp.org has address 81.94.123.17
0.nixos.pool.ntp.org mail is handled by 0 .
1.nixos.pool.ntp.org has address 185.32.222.237
1.nixos.pool.ntp.org has address 85.2.31.162
1.nixos.pool.ntp.org has address 178.209.50.229
1.nixos.pool.ntp.org has address 84.16.73.33
1.nixos.pool.ntp.org mail is handled by 0 .
2.nixos.pool.ntp.org has address 81.94.123.16
2.nixos.pool.ntp.org has address 62.2.85.186
2.nixos.pool.ntp.org has address 82.197.162.18
2.nixos.pool.ntp.org has address 85.195.224.28
2.nixos.pool.ntp.org has IPv6 address 2001:1600:4:1::f
2.nixos.pool.ntp.org has IPv6 address 2001:1620:2777:b::128
2.nixos.pool.ntp.org has IPv6 address 2001:1620:51be:400::1
2.nixos.pool.ntp.org has IPv6 address 2a00:7580:60:211::52
2.nixos.pool.ntp.org mail is handled by 0 .
3.nixos.pool.ntp.org has address 156.106.214.48
3.nixos.pool.ntp.org has address 195.186.4.100
3.nixos.pool.ntp.org has address 185.122.238.196
3.nixos.pool.ntp.org has address 217.147.223.78
3.nixos.pool.ntp.org mail is handled by 0 .
```

Note that the IPs are _similar_ but unique.

> The [intended way](https://www.ntppool.org/en/use.html) to use the ntp.org pool in ntpd is to generate four server entries

This, I believe, is catering for software that doesn't support the `pool` option. Compare:

- https://manpages.ubuntu.com/manpages/trusty/man5/ntp.conf.5.html # 2014
- https://manpages.ubuntu.com/manpages/resolute/man5/ntp.conf.5.html # 2026

There's also no harm in having a "pool" that only has a single NTP server record in it, it'll be used and mixed in with the other configured NTP servers as normal.

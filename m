From: "konekohana" <konekohana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntp: incorrect default ntpd configuration with four pool entries
Date: Fri, 07 Nov 2025 17:28:08 +0000
Message-ID: <459218.c3503809472@nixpkgs.nixlore.dev>
In-Reply-To: <459218@nixpkgs.nixlore.dev>
References: <459218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459218#issuecomment-3503809472
X-GitHub-Login: konekohana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That seems incorrect, as it subscribes the ntp server to essentially the same pool four times.

> It doesn't. These DNS records return different IP addresses, as shown by even your own output:

They return different addresses as a load balancing mechanism, and there seems to be some internal partitioning between the four domains, but ultimately they all return servers from the ntp.org pool. The only functional difference that I'm aware of is that the `2.*` domains return `AAAA` records and the others don't. The behavior is most apparent in regions with fewest ntp servers in the pool, e.g. (at the time of writing):
```
$ for domain in {0..3}.mc.pool.ntp.org; do echo "$domain:"; drill -Q "$domain" | sort; done
0.mc.pool.ntp.org:
88.209.121.106
1.mc.pool.ntp.org:
88.209.121.106
2.mc.pool.ntp.org:
88.209.121.106
3.mc.pool.ntp.org:
88.209.121.106
```
my point however isn't against using `pool` entry in the default configuration, I'm arguing against using four `pool` entries in the default configuration because it's wasteful. It might lead to slightly more precise time as discussed in the reddit thread @eclairevoyant brought up, but nixos switched to that configuration as a side effect of the new heuristic, not intentionally, and users who are after the incremental gains probably will probably tune their configuration anyway and the change in default config won't affect them.

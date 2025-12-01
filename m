From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 01 Dec 2025 18:37:06 +0000
Message-ID: <459520.c3598257402@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3598257402
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error before enable nft.

```
+ NFT_RULESET=$';\nadd table inet lxc;\nflush table inet lxc;\nadd chain inet lxc input { type filter hook input priority 0; };\nadd rule inet lxc input iifname waydroid0 udp dport { 53, 67 } accept;\nadd rule inet lxc input iifname waydroid0 tcp dport { 53, 67 } accept;\nadd chain inet lxc forward { type filter hook forward priority 0; };\nadd rule inet lxc forward iifname waydroid0 accept;\nadd rule inet lxc forward oifname waydroid0 accept;\nadd table ip lxc;\nflush table ip lxc;\nadd chain ip lxc postrouting { type nat hook postrouting priority 100; };\nadd rule ip lxc postrouting ip saddr 192.168.240.0/24 ip daddr != 192.168.240.0/24 counter masquerade'
+ nft $';\nadd table inet lxc;\nflush table inet lxc;\nadd chain inet lxc input { type filter hook input priority 0; };\nadd rule inet lxc input iifname waydroid0 udp dport { 53, 67 } accept;\nadd rule inet lxc input iifname waydroid0 tcp dport { 53, 67 } accept;\nadd chain inet lxc forward { type filter hook forward priority 0; };\nadd rule inet lxc forward iifname waydroid0 accept;\nadd rule inet lxc forward oifname waydroid0 accept;\nadd table ip lxc;\nflush table ip lxc;\nadd chain ip lxc postrouting { type nat hook postrouting priority 100; };\nadd rule ip lxc postrouting ip saddr 192.168.240.0/24 ip daddr != 192.168.240.0/24 counter masquerade'
Error: No such file or directory; did you mean table 'nat' in family ip?
```

So I enabled nft and reboot. Then I get the dnsmasq error.

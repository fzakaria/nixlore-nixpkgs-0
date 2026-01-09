From: "iamtoaster" <iamtoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge: TUN is blocked by nftables by default
Date: Fri, 09 Jan 2026 07:53:16 +0000
Message-ID: <477636.c3727605826@nixpkgs.nixlore.dev>
In-Reply-To: <477636@nixpkgs.nixlore.dev>
References: <477636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477636#issuecomment-3727605826
X-GitHub-Login: iamtoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is extremely strange. After loading your ruleset (with minimal modification to account for the fact I do not hace a virbr0 interface and adding tracing statements to the start of basically every chain), I still get the same result. Here are the traces:
```
trace id 3ed2d458 ip libvirt_network guest_nat conntrack: ct direction original ct state new ct status dnat-done ct id 521440504 
trace id 3ed2d458 ip libvirt_network guest_nat packet: oif "Mihomo" ip saddr 198.18.0.1 ip daddr 192.168.0.1 ip dscp cs0 ip ecn not-ect ip ttl 64 ip id 55850 ip length 70 udp sport 55138 udp dport 53 udp length 50 udp checksum 41003 
trace id 3ed2d458 ip libvirt_network guest_nat rule meta nftrace set 1 (verdict continue)
trace id 3ed2d458 ip libvirt_network guest_nat policy accept 

trace id 41c0334f inet nixos-fw rpfilter conntrack: ct direction reply ct state established ct status seen-reply,confirmed,snat-done,dnat-done ct id 521440504 
trace id 41c0334f inet nixos-fw rpfilter packet: iif "Mihomo" ip saddr 192.168.0.1 ip daddr 198.18.0.1 ip dscp cs0 ip ecn not-ect ip ttl 64 ip id 55851 ip protocol udp ip length 59 udp sport 53 udp dport 55138 udp length 39 udp checksum 2711 
trace id 41c0334f inet nixos-fw rpfilter rule meta nftrace set 1 (verdict continue)
trace id 41c0334f inet nixos-fw rpfilter rule jump rpfilter-allow (verdict jump rpfilter-allow)
trace id 41c0334f inet nixos-fw rpfilter policy drop 
trace id 41c0334f inet nixos-fw rpfilter conntrack: ct direction reply ct state established ct status seen-reply,confirmed,snat-done,dnat-done ct id 521440504 
trace id 41c0334f inet nixos-fw rpfilter packet: iif "Mihomo" ip saddr 192.168.0.1 ip daddr 198.18.0.1 ip dscp cs0 ip ecn not-ect ip ttl 64 ip id 55850 ip protocol udp ip length 86 udp sport 53 udp dport 55138 udp length 66 udp checksum 55042 
trace id 41c0334f inet nixos-fw rpfilter rule meta nftrace set 1 (verdict continue)
trace id 41c0334f inet nixos-fw rpfilter rule jump rpfilter-allow (verdict jump rpfilter-allow)
trace id 41c0334f inet nixos-fw rpfilter policy drop
```

As you can see, dropped at rpfilter. Here is the loaded ruleset: https://0x0.st/PHkw.nft

To obtain these results, I did the following:

- Download the rules
- Load the rules: `sudo nft flush ruleset && sudo nft -f ./rules.nft`
- To make it easier, close everything that might send packets (so, anything but clash itself and a terminal, maybe stop virtual machines/containers if you have any)
- Run `sudo nft monitor trace`
- In another terminal, run `curl icanhazip.com`
- The traces just like the ones provided above instantly appear in the trace.

If everything works fine, however, please check if the IP returned belongs to your proxy or not, maybe your connection just goes directly, bypassing the proxy? If so, check your routing table using `ip route show table all`.  For comparison, my routing table looks like this: https://0x0.st/PHkY.txt

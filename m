From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update `k3s_1_32`, `k3s_1_33` and `k3s_1_34`
Date: Tue, 17 Feb 2026 23:16:35 +0000
Message-ID: <491421.c3917569726@nixpkgs.nixlore.dev>
In-Reply-To: <491421@nixpkgs.nixlore.dev>
References: <491421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491421#issuecomment-3917569726
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know if the failing check is something to really worry about? To me it seems like the [script](https://github.com/k3s-io/k3s/blob/e96330febe5340ccb2c3bb65c12bc6848c7de712/contrib/util/check-config.sh) expects config that is legacy in 6.18, but everything else works.

@rorosen I think I can answer this, I'm pretty sure nothing is actually broken and it's just the upstream check script.

All the options are for [`IP_NF_IPTABLES_LEGACY`](https://github.com/torvalds/linux/blob/e81dd54f62c753dd423d1a9b62481a1c599fb975/net/ipv4/netfilter/Kconfig#L13-L22) (`IP_NF_FILTER` and `IP_NF_NAT` directly, `IP_NF_TARGET_MASQUERADE` through `IP_NF_NAT`), which we don't need by default in NixOS since our `iptables` package is actually `iptables-nft`:
```console
$ iptables -V
iptables v1.8.11 (nf_tables)
```
And quickly grepping through k3s' source, it seems to always use the system iptables if it's available (incl. in the go code, since [`coreos/go-iptables`](https://github.com/coreos/go-iptables) also just calls the system iptables): https://github.com/search?q=repo%3Ak3s-io%2Fk3s%20iptables&type=code

So, theoretically there shouldn't be any problems. All tests passing if the check is skipped also seems to confirm this, something would definitely break if k3s actually couldn't use iptables. And FYI tests are currently failing because of this even on master, so I think we can just remove the check for now and merge.

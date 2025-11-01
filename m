From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec-firewall-bouncer: init module
Date: Sat, 01 Nov 2025 20:00:19 +0000
Message-ID: <446106.c3476749107@nixpkgs.nixlore.dev>
In-Reply-To: <446106@nixpkgs.nixlore.dev>
References: <446106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446106#issuecomment-3476749107
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason I'm getting this error:
> 
> ```
> Nov 01 10:56:53 haddock cs-firewall-bouncer[130288]: time="2025-11-01T10:56:53-07:00" level=info msg="Starting crowdsec-firewall-bouncer v0.0.34"
> Nov 01 10:56:53 haddock cs-firewall-bouncer[130288]: time="2025-11-01T10:56:53-07:00" level=info msg="backend type: iptables"
> Nov 01 10:56:53 haddock cs-firewall-bouncer[130288]: time="2025-11-01T10:56:53-07:00" level=fatal msg="unable to find ipset"
> Nov 01 10:56:53 haddock systemd[1]: crowdsec-firewall-bouncer.service: Control process exited, code=exited, status=1/FAILURE
> ```
> 
> This is the rest of my CrowdSec configuration: https://gist.github.com/poperigby/0557027ffad1b58fcf6374785d8a994a

Thanks for the test!

The error is because `ipset` is not in the path of the service.
[Doing a quick search in the upstream repo](https://github.com/search?q=repo%3Acrowdsecurity/cs-firewall-bouncer%20LookPath&type=code), it seems to only call external binaries when using `iptables`/`ipset` modes (for `nftables`, [it uses the nftables go library](https://github.com/crowdsecurity/cs-firewall-bouncer/blob/main/pkg/nftables/nftables.go#L11)).

I've added these packages in the service path when using these modes.

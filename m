From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Wed, 10 Jun 2026 10:36:08 +0000
Message-ID: <521022.c4669204443@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#issuecomment-4669204443
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh, i am seeing concerning log output of the NixOS test:
```
client_allowed_audit # [   18.172946] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  rule: [-P output ACCEPT -t mangle]
client_allowed_audit # [   18.181811] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  Error while running firewall rule, ipv6 err: exit status 1
client_allowed_audit # [   18.184488] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  rule: [-P output ACCEPT -t mangle]
client_blocked_audit # [   18.087934] opensnitchd[1055]: [2026-06-10 10:27:07]  ERR  Error while running firewall rule, ipv4 err: exit status 1
client_blocked_audit # [   18.090356] opensnitchd[1055]: [2026-06-10 10:27:07]  ERR  rule: [-P postrouting ACCEPT -t mangle]
client_allowed_audit # [   18.193694] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  Error while running firewall rule, ipv4 err: exit status 1
client_allowed_audit # [   18.196349] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  rule: [-P forward ACCEPT -t mangle]
client_blocked_audit # [   18.107714] opensnitchd[1055]: [2026-06-10 10:27:07]  ERR  Error while running firewall rule, ipv6 err: exit status 1
client_allowed_audit # [   18.205392] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  Error while running firewall rule, ipv6 err: exit status 1
client_allowed_audit # [   18.207946] opensnitchd[1089]: [2026-06-10 10:27:06]  ERR  rule: [-P forward ACCEPT -t mangle]
client_blocked_audit # [   18.111258] opensnitchd[1055]: [2026-06-10 10:27:07]  ERR  rule: [-P postrouting ACCEPT -t mangle][   18.334616] 8021q: 802.1Q VLAN Support v1.8
...
```

Investigating. I did not see that output back when i merged this, and somehow the test still passes, everything seems to work. I am really confused.

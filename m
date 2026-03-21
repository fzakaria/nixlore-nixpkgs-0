From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Sat, 21 Mar 2026 23:19:02 +0000
Message-ID: <501959.c4104802233@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4104802233
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this out and now it properly reports bad configurations, e.g.:

```
named.conf> Checking named configuration file...
named.conf> dns_rdata_fromtext: /nix/store/pd2f9l2ikb2g2hksyh7vkqnzilqdqhwm-zone-home.arpa:21: near 'something': extra input text
named.conf> zone home.arpa/IN: loading from master file /nix/store/pd2f9l2ikb2g2hksyh7vkqnzilqdqhwm-zone-home.arpa failed: extra input text
named.conf> zone home.arpa/IN: not loaded due to errors.
named.conf> _default/home.arpa/IN: extra input text
```

Thanks for fixing this! I looked at it myself but was having a hard time, so I'm glad you managed to pick this up. It took a bit of fighting with BIND to setup the DNS server properly, hopefully the next person will get better diagnostics about bad configs before they deploy it. And me too for future changes :).

The happy flow also seems to work fine.

Only thing I have is the runHook calls, I think they should be kept? Or did something change in nixpkgs that they're not required anymore?

From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sat, 27 Dec 2025 21:55:42 +0000
Message-ID: <474377.c3694249312@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3694249312
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way would be to just add `iproute2` to the path in wrapProgram:

```patch
    wrapProgram "$out/bin/ivpn-service" \
      --suffix PATH : ${
        lib.makeBinPath [
          iptables
          gawk
          util-linux
+         iproute2
        ]
```

It looks like this is also a potential error in the nix package in `daemon/vpn/wireguard/wireguard_linux.go` that just hadn't popped up yet

Edit: with this patch I can successfully connect with v2ray, and it works just as well without the `tags = ...` additions.

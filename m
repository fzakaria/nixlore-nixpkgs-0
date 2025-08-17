From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking/firewall-nftables: add extraInputRulesEarly to enable drop rules
Date: Sun, 17 Aug 2025 13:35:27 +0000
Message-ID: <432491.c3194391539@nixpkgs.nixlore.dev>
In-Reply-To: <432491@nixpkgs.nixlore.dev>
References: <432491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432491#issuecomment-3194391539
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: to achieve the desired outcome in the motivation, I would actually suggest to create a different table to handle this. You can just register mutliple hooks in different tables, and nftables will traverse all of them, and any hook can decide to drop the packet.

I would recommend just to do
```nix
networking.nftables.tables.ip_drop = {
  family = "inet";
  content = ''
    set blocked-ip4 {
      typeof ip saddr
      flags interval
      auto-merge
    }
    chain input {
      type filter hook input priority filter; policy accept;

      ip saddr @blocked-ip4 counter drop
    }
  '';
};
```

Now you also have the flexibility of being able to dynamically modify the set.

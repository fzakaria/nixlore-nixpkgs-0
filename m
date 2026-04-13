From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 18:58:16 +0000
Message-ID: <502388.c4238878414@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4238878414
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philipwilk Added an assertion that errors out if `networking.nftables.enable` is true.

Your firewall detection logic isn't working as you expect.  `pkgs.iptables` is actually `pkgs.iptables-nftables-compat` which is actually using `nftables` and works like a charm.  So with your defined dependencies (`[ iptables ipset ]`) you are using `nft`, too, and everything is fine.

What *really* would break as this is now would not be someone using `nftables` but explicitly using the legacy `iptables` firwall backend through

```nix
…
  networking.firewall = {
    backend = "iptables";
    package = pkgs.iptables-legacy;
  }
```

because your alleged dependency (`pkgs.iptables`) would still be the `nftables-compat` one. ;)

**Edit:**

Minor setbacks aside, kudos to everyone involved (both original PR and this one):  This is working perfectly well with my shiny new HomeAssistant installation.  And thanks to NixOS being NixOS the above hazzle (no `/bin/bash`) just easily went away with rolling back to the latest generation for a Lights-are-switchable-again-quickly solution.

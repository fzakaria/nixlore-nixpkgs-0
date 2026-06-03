From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 03 Jun 2026 11:27:38 +0000
Message-ID: <446307.c4611832283@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4611832283
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently on nixos-26.05 channel. If this is merged, how I can override my config to get this package from unstable?

That's... a good question https://emojis.tornaxo7.de/monkaHmm.png. I don't know exactly how to do that but I _guess_ it would be something like this (assuming you're using flakes):

1. Add an `unstable` attribute in `inputs`.
2. Now you can follow this section: [Replace Modules](https://nixos.org/manual/nixos/stable/#sec-replace-modules)
    But instead of adding an `unstable` channel I think you an simply add
```nix
imports = [
    (unstable + "nixos/modules/services/security/crowdsec.nix")
    (unstable + "nixos/modules/services/security/crowdsec-firewall-bouncer.nix")
];
```

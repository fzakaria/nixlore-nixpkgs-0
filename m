From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Wed, 10 Jun 2026 11:00:18 +0000
Message-ID: <521022.c4669410856@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#issuecomment-4669410856
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/ed85ddc2-830b-40f6-8eda-ce4e96564613
```
$ diff <(jq --sort-keys . /nix/store/wqw3cfpib44ci3313szvxv6knrpz9zi0-default-config.json) <(jq --sort-keys . /nix/store/dyacn49rrfxqgnp1n7jh2i4s67ygixyx-opensnitch-config.json)
7c7,12
<   "Firewall": "nftables",
---
>   "Ebpf": {
>     "EventsWorkers": 8,
>     "ModulesPath": null,
>     "QueueEventsSize": 0
>   },
>   "Firewall": "iptables",
24c29
<     "Path": "/etc/opensnitchd/rules/"
---
>     "Path": "/var/lib/opensnitch/rules"
```
I didn't notice this on my laptop system because i am running `nftables`. The NixOS test uses `networking.nftables.enable = false;`, the default. I had *assumed* this means it uses `iptables` instead, but it seems it isn't that easy.

Our `iptables` is built with nftables compatibility:
https://github.com/NixOS/nixpkgs/blob/a799d3e3886da994fa307f817a6bc705ae538eeb/pkgs/by-name/ip/iptables/package.nix#L17

This means it is *probably* safe to just default to `nftables` backend, even if using iptables. But i'd still like to know what exactly went wrong here, iptables backend should work.

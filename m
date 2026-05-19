From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 20:35:45 +0000
Message-ID: <519957.rc3269457887@nixpkgs.nixlore.dev>
In-Reply-To: <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269457887
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -167,19 +190,43 @@ in
> [...]
>              - `services.suricata.settings.af-xdp`
>              - `services.suricata.settings.dpdk.interfaces`
>              - `services.suricata.settings.pcap`
>            '';
>          }
> +        {
> +          assertion =
> +            if builtins.length captureInterfaces == 0 then listIsSequential netfilterQueuesSorted else true;

perfect opportunity for Nix's implies operator (`->`) 😄 

```suggestion
            builtins.length captureInterfaces == 0 -> listIsSequential netfilterQueuesSorted;
```

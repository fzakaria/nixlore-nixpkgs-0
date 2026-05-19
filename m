From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 20:30:47 +0000
Message-ID: <519957.rc3269431335@nixpkgs.nixlore.dev>
In-Reply-To: <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.patch.0be008b7aa14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269431335
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -167,19 +190,43 @@ in
> [...]
> -          assertion = (builtins.length captureInterfaces) > 0;
> +          assertion = lib.xor ((builtins.length captureInterfaces) > 0) (
> +            (builtins.length netfilterQueuesSorted) > 0
> +          );
> +          message = "services.suricata.netfilterQueues is mutually exclusive with other capture modes (e.g. af-packet).";
> +        }
> +        {
> +          assertion = (builtins.length captureInterfaces) > 0 || (builtins.length netfilterQueuesSorted) > 0;

This assertion seems to be redundant due to the one above. If the first assertion is true, then this second one is also true (XOR implies OR).

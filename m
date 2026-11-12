From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 00:39:04 +0000
Message-ID: <583440.rc4544834872@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4544834872
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,230 @@
> [...]
> +            str
> +            (listOf str)
> +          ]);
> +
> +        options = {
> +          HOST = lib.mkOption {
> +            type = lib.types.str;
> +            default = "0.0.0.0";

Can we default to `127.0.0.1` instead? Binding to all interfaces exposes a financial application whenever the firewall is disabled. Users can opt into external access explicitly.


```suggestion
            default = "127.0.0.1";
```

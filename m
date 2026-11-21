From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: load tcp_diag kernel module if tcpstat node collector is enabled
Date: Sat, 21 Nov 2026 01:49:02 +0000
Message-ID: <535387.rc4649777798@nixpkgs.nixlore.dev>
In-Reply-To: <535387.rc3797054495@nixpkgs.nixlore.dev>
References: <535387@nixpkgs.nixlore.dev> <535387.rc3797054495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535387#discussion_r4649777798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -577,6 +577,18 @@ in
>          hardware.rtl-sdr.enable = mkDefault true;
>        })
>      ]
> +    ++ [
> +      (mkIf config.services.prometheus.exporters.node.enable {
> +        # tcpstat depends on tcp_diag kernel module.
> +        # If security.lockKernelModules is enabled, this module can't be loaded at runtime despite being required.
> +        # Fix: load the kernel module if tcpstat is enabled.

I am talking about this part:

```
load the kernel module if tcpstat is enabled.
```

why not load the kernel module if we know it nust be loaded and should be loaded with security.lockKernelModules ?

> the dependency of node exporter with tcpstat on tcp_diag kernel module is obvious.

I assume you mean with the comment, because if it is obvious without the comment, then maybe we don't need it at all 😅

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: load tcp_diag kernel module if tcpstat node collector is enabled
Date: Mon, 17 Aug 2026 18:24:57 +0000
Message-ID: <535387.rc3797820836@nixpkgs.nixlore.dev>
In-Reply-To: <535387.rc3797054495@nixpkgs.nixlore.dev>
References: <535387@nixpkgs.nixlore.dev> <535387.rc3797054495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535387#discussion_r3797820836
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

tcpstat is probably enabled through setting or extraArgs, right? I thought the comment refers to that.

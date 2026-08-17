From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: load tcp_diag kernel module if tcpstat node collector is enabled
Date: Mon, 17 Aug 2026 19:58:34 +0000
Message-ID: <535387.rc3798391704@nixpkgs.nixlore.dev>
In-Reply-To: <535387.rc3797054495@nixpkgs.nixlore.dev>
References: <535387@nixpkgs.nixlore.dev> <535387.rc3797054495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535387#discussion_r3798391704
X-GitHub-Login: GrimmTheShrimp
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

See below:
```
lib.elem "tcpstat" config.services.prometheus.exporters.node.enabledCollectors
```
Which is part of rfc42 freeform config in this very file. The example for node collectors is even explicitly in 442. *This is where that config is made*. I am still confused as to what you actually want here - i am changing what that setting does in the file that setting is defined, what else am i supposed to do in your mind?

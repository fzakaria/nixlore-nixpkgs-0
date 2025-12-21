From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Sun, 21 Dec 2025 12:01:59 +0000
Message-ID: <460730.rc2637777830@nixpkgs.nixlore.dev>
In-Reply-To: <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2637777830
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -79,14 +108,32 @@ in
> [...]
> +        CapabilityBoundingSet = lib.mkIf cfg.smartmon.enable [
> +          "CAP_SYS_RAWIO"
> +          "CAP_SYS_ADMIN"
> +        ];
> +
> +        # Device access for SMART monitoring
> +        DeviceAllow = lib.mkIf (cfg.smartmon.enable && cfg.smartmon.deviceAllow != [ ]) (
> +          map (device: "${device} r") cfg.deviceAllow

I think this cfg.deviceAllow should be replaced with cfg.smartmon.deviceAllow.

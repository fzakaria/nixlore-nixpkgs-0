From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sat, 21 Feb 2026 13:09:30 +0000
Message-ID: <490641.rc2836171052@nixpkgs.nixlore.dev>
In-Reply-To: <490641.rc2835946916@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev> <490641.rc2835946916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#discussion_r2836171052
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -110,6 +110,36 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ProtectSystem = "strict";
> +        UMask = "0077";

I thought about this, but I preferred to submit a conservative set of sandboxing settings that minimized the probability of breaking someone setup. I would prefer to submit (or someone else) a follow-up PR for this.

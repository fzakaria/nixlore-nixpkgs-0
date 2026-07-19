From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sun, 19 Jul 2026 13:40:39 +0000
Message-ID: <490641.rc3610656387@nixpkgs.nixlore.dev>
In-Reply-To: <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev> <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#discussion_r3610656387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -110,6 +108,38 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ProtectSystem = "strict";
> +        UMask = "0017";

What is your intention for the group permissions here? The result would be `g+rw`, but generally you'd want `g+rx` which is `0027` instead.

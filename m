From: "ozturkkl" <ozturkkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Sun, 29 Mar 2026 21:00:15 +0000
Message-ID: <499988.rc3006765829@nixpkgs.nixlore.dev>
In-Reply-To: <499988.rc2991641248@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.rc2991641248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r3006765829
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/framework-control.nix b/nixos/modules/services/hardware/framework-control.nix
> @@ -0,0 +1,40 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +      };

I applied the ones I thought wouldn't cause regressions. I'm trying to keep the service more in line with other distros, and limiting it here too much may have difficult-to-debug consequences. I'd rather do the improvements slowly over time.

But if you have any specific ones you feel like should be included I can add them and test the app again.

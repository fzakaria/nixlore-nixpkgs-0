From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Fri, 24 Oct 2025 00:13:19 +0000
Message-ID: <454768.rc2458073676@nixpkgs.nixlore.dev>
In-Reply-To: <454768.rc2455886278@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.rc2455886278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2458073676
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/antec.nix b/nixos/modules/hardware/antec.nix
> @@ -0,0 +1,84 @@
> [...]
> +      unitConfig = {
> +        Description = "Antec Flux Pro Display Service";
> +        StartLimitIntervalSec = "5";
> +      };
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStartPre = "${pkgs.coreutils}/bin/sleep 5";

If I remove the sleep and it starts too early seems to break the program and the case display never starts working... So an issue with upstream presumably.

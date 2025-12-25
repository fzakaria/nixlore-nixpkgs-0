From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 20:06:32 +0000
Message-ID: <473479.rc2647244282@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645537188@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647244282
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -359,131 +385,179 @@ in
> [...]
> -          '';
> +          wants = [ "network-online.target" ];
>  
>            serviceConfig = {
> -            RuntimeDirectory = "slurmdbd";
>              Type = "simple";
> -            PIDFile = "/run/slurmdbd.pid";
> +            ExecStart = "${wrappedSlurm}/bin/slurmrestd $SLURMRESTD_OPTIONS";

You're right, I'll update it to have a dedicated option.

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 15:34:44 +0000
Message-ID: <473479.rc2647123621@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645528445@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645528445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647123621
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -364,6 +364,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      slurmrestd = 328;

Ok. I see what you mean. I think, to achieve that, we do not need to reserve a UID/GID. Just creating the `slurmrestd` user (and its group) via ` users.users.slurmrestd` should be sufficient to achieve that. That is how other NixOS modules operate.
The UID/GID numbered list is a precious resource that should be used only when necessary.

From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Wed, 24 Dec 2025 17:48:19 +0000
Message-ID: <473479.rc2646103939@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645528445@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645528445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2646103939
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -364,6 +364,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      slurmrestd = 328;

It's useful when using tls/s2n, where you need to [generate a certificate and key](https://slurm.schedmd.com/tls.html#s2n_setup) for slurmrestd that is owned by its user and group. If it uses a dynamic UID/GID, the user must first activate the service, let it fail, create the files with the newly created user and group, and then restart the service. If they're fixed, it's possible to configure the files correctly ahead of time so the first activation of the service doesn't fail.

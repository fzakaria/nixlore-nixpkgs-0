From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Thu, 12 Feb 2026 08:20:13 +0000
Message-ID: <488429.rc2797380801@nixpkgs.nixlore.dev>
In-Reply-To: <488429.rc2795754789@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.rc2795754789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2797380801
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -62,6 +62,19 @@ in
> [...]
> +      It is recommended to create an explicit systemd oneshot service instead,
> +      that is pulled in at the right time during the boot process.
> +      See https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html
> +      for more information on possible targets that can be used for this.
> +
> +      If you also want to run this service upon waking up from resume, the recommended
> +      method to do so is described here:
> +      https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#sleep.target

I don't think that what we do is wrong, it works and is probably conceptually easier to understand.
I think their way is mainly useful if you want a single unit that handles both before and after, but I don't see an issue with using two separate units for that like we do either.

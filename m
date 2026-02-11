From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Wed, 11 Feb 2026 22:06:20 +0000
Message-ID: <488429.rc2795754789@nixpkgs.nixlore.dev>
In-Reply-To: <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev> <488429.patch.df0b0d2f147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#discussion_r2795754789
X-GitHub-Login: ElvishJerricco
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

It's interesting that the documentation here suggests our `post-resume.service` is doing it wrong :P

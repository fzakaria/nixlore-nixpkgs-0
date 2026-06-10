From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 21:07:58 +0000
Message-ID: <530106.rc3391521084@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3391324206@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3391324206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391521084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -325,7 +325,11 @@ in
>        i18n.inputMethod.enable = mkDefault true;
>        i18n.inputMethod.type = mkDefault "ibus";
>        programs.dconf.enable = true;
> -      security.polkit.enable = true;
> +      security.polkit = {
> +        enable = true;
> +        # Required by gnome-initial-setup, gnome-system-monitor, gvfs for admin://
> +        enablePkexecWrapper = true;

I did it for budgie, because it did it for polkit already. I can migrate everything to `mkDefault`, I think that's a much better choice anyway.

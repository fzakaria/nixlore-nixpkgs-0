From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:31:28 +0000
Message-ID: <530106.rc3391324206@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.947ef21d343d@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.947ef21d343d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391324206
X-GitHub-Login: GrimmTheShrimp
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

Any reason why budgie and cosmic are `lib.mkDefault` while gnome is not? I understand `g-r-d`, because that actively uses it, but with "global" gnome this is a heuristic people may want to override if not using system monitor or such. Not sure how required the initial setup thing is though. If you can't get gnome running without at one point having pkexec, this is probably fine. In that case, dismiss this one and move on. I am not really familiar with gnome things.

(same applies to cinnamon and xfce)

From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 04:23:22 +0000
Message-ID: <539810.rc3556351951@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3556186429@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3556186429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3556351951
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -186,7 +186,16 @@ in
> [...]
>          You can stop this warning from appearing by setting the option
>          `services.desktopManager.cosmic.showExcludedPkgsWarning` to `false`.
> -      ''
> +      '')
> +
> +      (lib.mkIf (lib.versionOlder lib.version "26.11") ''
> +        The Secret Service provider used by COSMIC `gnome-keyring` is going
> +        to be replaced by `oo7` starting 26.11.

I updated the wording so the warning better notifies users about the possible consequence of using `gnome-keyring` after migrated, could you check again please

From: "rogierknoester" <rogierknoester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: fix missing user attribute in BindPaths
Date: Thu, 15 Oct 2026 10:24:05 +0000
Message-ID: <573177.rc4281818033@nixpkgs.nixlore.dev>
In-Reply-To: <573177.patch.ab558895457b@nixpkgs.nixlore.dev>
References: <573177@nixpkgs.nixlore.dev> <573177.patch.ab558895457b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573177#discussion_r4281818033
X-GitHub-Login: rogierknoester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -435,7 +435,7 @@ in
>                BindPaths = [
>                  "/dev/zfs"
>                  # Required if outside of /var
> -                config.users.users.syncoid.home
> +                config.users.users.${cfg.user}.home

~The user I've got configured has a `createHome = false`, would that still work with this?~

Can confirm this works :)

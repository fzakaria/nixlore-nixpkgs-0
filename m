From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-groups: move home directory creation to systemd-tmpfiles
Date: Wed, 08 Oct 2025 09:54:15 +0000
Message-ID: <449251.rc2413277628@nixpkgs.nixlore.dev>
In-Reply-To: <449251.patch.d0263bd9f8d7@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev> <449251.patch.d0263bd9f8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251#discussion_r2413277628
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,6 +891,18 @@ in
>          else
>            ""; # keep around for backwards compatibility
>  
> +      systemd.tmpfiles.settings."10-nixos-homedirs" =
> +        lib.mapAttrs'

I would prefer if you just used the code from userborn instead of implementing it differently.

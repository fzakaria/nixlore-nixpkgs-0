From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrfs: refactor autoScrub services
Date: Fri, 04 Sep 2026 16:52:43 +0000
Message-ID: <559627.rc3936188375@nixpkgs.nixlore.dev>
In-Reply-To: <559627.patch.22c344d55069@nixpkgs.nixlore.dev>
References: <559627@nixpkgs.nixlore.dev> <559627.patch.22c344d55069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559627#discussion_r3936188375
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -149,66 +149,117 @@ in
> [...]
> -            };
> -        in
> -        listToAttrs (map scrubTimer cfgScrub.fileSystems);
> +      systemd.services."btrfs-scrub@" = {
> +        description = "btrfs scrub on %f";
> +        documentation = [ "man:btrfs-scrub(8)" ];
> +        # scrub prevents suspend2ram or proper shutdown
> +        conflicts = [

`conflicts` and `before` can be removed on recent kernels. See https://github.com/NixOS/nixpkgs/pull/559560

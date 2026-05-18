From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Mon, 18 May 2026 13:28:37 +0000
Message-ID: <495581.rc3259265464@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc3178691717@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc3178691717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3259265464
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -698,12 +701,25 @@ in
> [...]
> +            options.boot.zfs.forceImportRoot.definitionsWithLocations == [
> +              {
> +                inherit (__curPos) file;
> +                value = true;
> +              }
> +            ]
> +          )
> +          "`boot.zfs.forceImportRoot` is using the default value of `true`. It is highly recommended to set it to `false`, the new default from 26.11 on, to reduce the risk of data loss. Alternatively, you can silence this warning by explicitly setting it to `true`.";

Exporting on installer shutdown sounds like a great idea. Exporting on every shutdown I'm less in favor of.

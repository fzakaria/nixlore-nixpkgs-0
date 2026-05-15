From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Fri, 15 May 2026 21:51:24 +0000
Message-ID: <495581.rc3251184910@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc3178691717@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc3178691717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3251184910
X-GitHub-Login: SuperSandro2000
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

> then `zpool export` (as is good practice)

Interesting 🤔 No one ever told me that and all the people I know do not do that or teach that and just do a reboot.

Should we add a shutdown unit that does zfs export for all imported zpools? Than that problem would become a lot rarer.

> Only an advanced or experienced user should even consider putting zfs on root.

That doesn't match the reality what people are doing. Probably half of the people around me use zfs on root with not even a handful of datasets and they are beginners to intermediates. Why do they do that? Compression saves a lot of storage especially on the nix store, because snapshots are very cool and you can easily add deduped parts on your disks. 

> only distro or OS shipping an equivalent to forceImportRoot defaulted to on. 

That's because other Distros probably ship a documentation where you get instructions to set things up.

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Mon, 04 May 2026 19:26:55 +0000
Message-ID: <495581.rc3183961560@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc3178691717@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc3178691717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3183961560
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

I'm not sure there's any real risk here, but I suspect we're the only distro or OS shipping an equivalent to `forceImportRoot` defaulted to on. I'm therefore in favor of changing this default, to make it consistent with how zfs works elsewhere.

My personal opinion is that zfs itself is an advanced filesystem. I wouldn't recommend it for beginners, and only for specific use cases for intermediate users. Users should understand the complexities and be willing to work through its problem areas, and its resource usage. Only an advanced or experienced user should even consider putting zfs on root.

Trying to hide host id as an implementation detail that users don't need to worry about, seems like the wrong strategy to me.

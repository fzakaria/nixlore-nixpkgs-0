From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Fri, 15 May 2026 22:41:06 +0000
Message-ID: <495581.rc3251355188@nixpkgs.nixlore.dev>
In-Reply-To: <495581.rc3178691717@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.rc3178691717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3251355188
X-GitHub-Login: ThinkChaos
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

> No one ever told me that and all the people I know do not do that or teach that and just do a reboot.

You probably already got this, but my understanding is every `import` should have a matching `export` *(at least) if you plan on using the pool from a different host*.

> Should we add a shutdown unit that does zfs export for all imported zpools? Than that problem would become a lot rarer.

Yeah I was thinking about that too. I think it'd be helpful since it's clearly not universal knowledge.  
We can just run `zpool export -a` on *installer* shutdown.  
I won't commit to anything, but might jump on it in a bit.

What I'm unsure of is doing it for non-installer NixOS.  
We `import` automatically, so having the `export` for those same pools would make it symmetrical, and as a nice bonus remove the need for `-f` when importing from, say, the installer.  
The part that's ambiguous to me is whether exporting & importing it on every reboot is a good idea.
On one hand, it slightly downgrades the protection: usually `export` is done explicitly by the sysadmin when they know they're going to move the pool. So the import error we have (should) prompt the sysadmin to think "do I understand why I need `-f`? Is my data actually safe if I do?"
On the other hand, it means `-f` is used less often, which reduces both `-f` warning fatigue, and consequences of misanswering (or not-asking) those sysadmin questions.
In practice I think it'd be fine, ZFS should guarantee export & import works, but we'd be doing things differently from everybody else (not that it'd be the first time) so I'm inclined to be conservative.

> That doesn't match the reality what people are doing. Probably half of the people around me use zfs on root with not even a handful of datasets and they are beginners to intermediates

I definitely agree, that's why I think it's important to have clear messaging and put the responsibility on the user. If they accept risks they don't fully understand it's on them, but at least the distro is not to blame.  
Basically for the same reason we enable the firewall by default.

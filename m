From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 12:33:54 +0000
Message-ID: <438559.rc2311925659@nixpkgs.nixlore.dev>
In-Reply-To: <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.patch.91a8fee3aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311925659
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -155,9 +155,7 @@ lib.runTests (
>        "x86_64-genode"
>      ];
>      testredox = mseteq redox [ "x86_64-redox" ];
> -    testgnu = mseteq gnu (
> -      linux # ++ kfreebsd ++ ...
> -    );
> +    testgnu = mseteq gnu linux; # ++ kfreebsd ++ ...

I was wondering whether it was intentional to apply the comment only to `linux` and not `gnu` or `mseteq`. That _seems_ to have been the sole purpose of the parentheses.

It [started off life](https://github.com/NixOS/nixpkgs/blob/b7fa5f13c95b4349d4193cd0e6e2c9b8b8a799c4/pkgs/lib/platforms.nix#L5) as:
```nix
gnu = linux;  /* ++ hurd ++ kfreebsd ++ ... */
```

Then being [refactored to](https://github.com/NixOS/nixpkgs/blob/8c99aab3ea4a9ddbd3918282da7861e674b4e7c4/lib/tests/systems.nix#L25) (in 8c99aab3ea4a9ddbd3918282da7861e674b4e7c4):
```nix
gnu = assertTrue (mseteq gnu (linux /* ++ hurd ++ kfreebsd ++ ... */));
```

I think we can conclude that **it is fine** for the comment to apply to the entire line, as you have done.

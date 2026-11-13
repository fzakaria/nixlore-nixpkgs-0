From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Fri, 13 Nov 2026 23:31:05 +0000
Message-ID: <531211.rc4569848824@nixpkgs.nixlore.dev>
In-Reply-To: <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev> <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#discussion_r4569848824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
> @@ -186,27 +211,20 @@ in
> [...]
> -        assertion = (config.users.users.${user} or { }) != { };
> -        message = "regreet: user ${user} does not exist. Please create it before referencing it.";
> -      }
> -    ];
> +    # For GTK pipeline shader cache directory, which is created at `$HOME/.cache`.
> +    # By default `$HOME` is `/var/empty` though, owned by root, so GTK is unable
> +    # to create it. `/var/empty` is intentionally immutable on NixOS (`chattr +i`),
> +    # so `systemd.tmpfiles` cannot create `/var/empty/.cache` either.

```suggestion
    # Provide a writeable `$HOME/.cache` for GTK pipeline shader cache
```

From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Mon, 09 Feb 2026 18:20:45 +0000
Message-ID: <488395.rc2783953224@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2783279844@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2783279844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2783953224
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -65,41 +67,81 @@ in
> [...]
> -  };
> +            mandb -C "$RUNTIME_DIRECTORY/man.conf" -q
> +          '';
> +          serviceConfig = {
> +            CacheDirectory = "man";
> +            RuntimeDirectory = "mandb";
> +            User = "mandb";
> +            InaccessiblePaths = [ "/etc" ]; # man-db will still read /etc/man_db.conf if it exists, even when setting -C path/to/config.conf

> That makes sense, but how is that related to /etc/man_db.conf?

I reordered the script so it should be more obvious that the contents of `-C "$RUNTIME_DIRECTORY/man.conf"` is:

```
MANDB_MAP $CACHE_DIRECTORY/nixos-manpages $CACHE_DIRECTORY/nixos-mandb
```

Which is the only configuration file we want mandb to see when we run it, because

> So what happens when you remove this InaccessiblePaths directive?

Mandb will scan both `/run/current-system/sw/share/man` and `/var/cache/man/nixos-manpages`.

The reason why we copy the man pages out of the nix store is so that the mtimes are something mandb can work with, if we don't do this, mandb will never update the cache.

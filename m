From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Mon, 09 Feb 2026 19:07:52 +0000
Message-ID: <488395.rc2784118879@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2783279844@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2783279844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2784118879
X-GitHub-Login: doronbehar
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

> If we set `InaccessiblePaths`, mandb only scans `/var/cache/man/nixos-manpages`.
> 
> If we don't set `InaccessiblePaths`, mandb scans both `/run/current-system/sw/share/man`

But how come setting `InaccessiblePaths = [ "/etc" ]` makes `mandb` avoid scanning `/run/current-system/sw/share/man`? If you want `mandb` to not scan `/run/current-system/sw/share/man`, maybe you should set `InaccessiblePaths = [ "/run/current-system/sw/share/man" ]`?

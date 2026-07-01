From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 15:46:22 +0000
Message-ID: <537167.rc3507299798@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501691301@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501691301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3507299798
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
> +            "tempdir '%s' exceeds %s bytes limit, defaulting to %s instead",
> +            tmpdir,
> +            MAX_TMPDIR_LENGTH,
> +            short_tmpdir,
>          )
>  
> -        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")
> +        tmpdir.cleanup()

> I've implemented a version of your suggested refactor that does always check if the tempdir is short enough before returning it. WDYT?

I really prefer that we don't. It is not like that the user has any way to fix this. It is still perfectly debuggable because the resulting directory will show in the debug logs eventually.

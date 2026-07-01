From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 15:51:30 +0000
Message-ID: <537167.rc3507334003@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501691301@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501691301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3507334003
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

If you're really that bothered about making sure the code is correct or not please write a test. It should be possible to set the `TMPDIR` to something and ensure that returned directory from this function is smaller than `MAX_TMPDIR_LENGTH`.

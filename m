From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:44:54 +0000
Message-ID: <537167.rc3501731961@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501691301@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501691301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501731961
X-GitHub-Login: jfly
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

Did you see the comment in my commit message explaining why I made this change? ("I also removed our assumptions on the behavior of Python's tempfile module..."). 

I can change this back but it will require adding yet another magic constant (8) tied to the implementation of cpython's tempfile module. Do you really think it's worth to to avoid a couple of syscalls?

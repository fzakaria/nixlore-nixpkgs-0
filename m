From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 15:29:46 +0000
Message-ID: <537167.rc3507184251@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501691301@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501691301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3507184251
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

I'm OK getting rid of the assert. My only issue with your suggested refactor is that it doesn't actually check if the shorter tempdir is short enough. I understand that this is unlikely to be an issue, but it did cause me to have to reread the code a few times at first, because I needed to confirm that that wasn't what was happening to me.

I've implemented a version of your suggested refactor that *does* always check if the tempdir is short enough before returning it. WDYT?

I also realized that we were incorrectly checking the length of the string representation of the filesystem path, but we should be checking the encoded byte length. I added a call to `os.fsencode` to correct that oversight.

From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 15:53:46 +0000
Message-ID: <540017.rc3553005415@nixpkgs.nixlore.dev>
In-Reply-To: <540017.patch.aead86a3b854@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev> <540017.patch.aead86a3b854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#discussion_r3553005415
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
> @@ -8,23 +8,15 @@
> [...]
>          yield
>      finally:
> -        if og_tmpdir is None:
> -            del os.environ["TMPDIR"]
> -        else:
> -            os.environ["TMPDIR"] = og_tmpdir
> +        # `tempfile` caches the tempdir, you must clear it for it to recompute.
> +        tempfile.tempdir = None

I suppose this isn't exactly side effect free, right? If `tempfile.tempdir` was already set to something before we went into this function, we'd be clearing it here.

More academically correct would be to stash the original value and restore it at the end. (I also acknowledge none of this really matters).

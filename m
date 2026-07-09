From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 16:01:32 +0000
Message-ID: <540017.rc3553057061@nixpkgs.nixlore.dev>
In-Reply-To: <540017.rc3553005415@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev> <540017.rc3553005415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#discussion_r3553057061
X-GitHub-Login: thiagokokada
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

We can't really re-assign this value safely anyway (`_gettempdir()` for example does a lock to do this safely, but of course to acquire the lock we would need to use a `tempfile._once_lock` that is an implementation detail). So I think this is fine.

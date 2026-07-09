From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 16:27:09 +0000
Message-ID: <540017.rc3553209917@nixpkgs.nixlore.dev>
In-Reply-To: <540017.rc3553124336@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev> <540017.rc3553124336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#discussion_r3553209917
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
> @@ -8,23 +8,15 @@
> [...]
> -    og_tmpdir = os.environ.get("TMPDIR")
> -
> +def tempfile_tempdir(path: str) -> typing.Generator[None]:
> +    Path(path).mkdir(exist_ok=True)
>      try:
> -        os.environ["TMPDIR"] = str(path)
> -        assert Path(tempfile.gettempdir()) == path
> +        og_tmpdir = tempfile.tempdir

Done.

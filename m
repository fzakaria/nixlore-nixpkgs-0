From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: refactor tempdir context manager in test_tmpdir.py
Date: Thu, 09 Jul 2026 15:26:10 +0000
Message-ID: <540017.rc3552815401@nixpkgs.nixlore.dev>
In-Reply-To: <540017.rc3552711248@nixpkgs.nixlore.dev>
References: <540017@nixpkgs.nixlore.dev> <540017.rc3552711248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540017#discussion_r3552815401
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_tmpdir.py
> @@ -13,18 +13,14 @@ def system_tempdir(path: Path) -> typing.Generator[None]:
> [...]
>      tempfile.tempdir = None
> -
> -    og_tmpdir = os.environ.get("TMPDIR")
> +    og_tmpdir = tempfile.gettempdir()
>  
>      try:
> -        os.environ["TMPDIR"] = str(path)
> +        tempfile.tempdir = path

Not sure what you're referring. Maybe you reviewed a previous version of this PR?

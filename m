From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 22:39:53 +0000
Message-ID: <537167.rc3509426254@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501659283@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501659283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3509426254
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -1,38 +1,85 @@
> [...]
>          )
> 
> -        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")
> +        tmpdir.cleanup()
> +        tmpdir = short_tmpdir
> 
> -    return TemporaryDirectory(prefix="nixos-rebuild.")
> +    assert len(tmpdir.name) <= MAX_TMPDIR_LENGTH, f"Temporary directory is too long: {tmpdir.name}, please specify a shorter one so Unix domain sockets can work."

Not sure, my point more is that the code is specific for Linux/OpenSSH, but in theory at least we could run other SSH implementations (not that we do, at least AFAIK).

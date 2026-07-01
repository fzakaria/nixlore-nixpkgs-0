From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 22:30:28 +0000
Message-ID: <537167.rc3509392778@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501659283@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501659283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3509392778
X-GitHub-Login: jfly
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

This socket path length limit is a limitation of the linux kernel though. What could other implementations possibly do, other than workarounds similar to what we've done here (ignore the given control path and pick a different, shorter one?)

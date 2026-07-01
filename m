From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 18:28:05 +0000
Message-ID: <537167.rc3508235307@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501659283@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501659283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3508235307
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

> What do other SSH implementations do to make this work? I'm happy to start a conversation with OpenSSH itself to see if they're willing to take on some of this burden.

We don't really support any other OpenSSH except OpenSSH right now, but I think there exists others like dropbear and I am not sure they have the same limitations or even if the current code actually works on it or not.

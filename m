From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 15:25:52 +0000
Message-ID: <537167.rc3507153720@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501659283@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501659283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3507153720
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

> I think this is the kind of code that doesn't really make sense to assert, since the assertion here is worse than continuing.

That sounds reasonable. This will change as I implement your suggestion [here](https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501798347).

> I actually really hate this code because it is very specific to OpenSSH implementation. I am not sure but it seems somewhat likely that this would work with other SSHs, it is just OpenSSH that seems problematic here.

I also hate all of this. What do other SSH implementations do to make this work? I'm happy to start a conversation with OpenSSH itself to see if they're willing to take on some of this burden. I agree it would be the best place for a fix/workaround.

From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:33:41 +0000
Message-ID: <537167.rc3501676245@nixpkgs.nixlore.dev>
In-Reply-To: <537167.rc3501659283@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev> <537167.rc3501659283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#discussion_r3501676245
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

You're correct that it's useless in the `else` case. I don't agree it's useless if we do go into the if statement, though. I've moved it into the `if` block, how do you feel about that?

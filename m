From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Mon, 29 Sep 2025 12:56:26 +0000
Message-ID: <440224.rc2387862058@nixpkgs.nixlore.dev>
In-Reply-To: <440224.r3279666899@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev> <440224.r3279666899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#discussion_r2387862058
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -568,6 +573,10 @@ rec {
>        # Test that ceph-volume exists since the build system has a tendency to
>        # silently drop it with misconfigurations.
>        test -f $out/bin/ceph-volume
> +
> +      # Assert that getopt patch from preConfigure covered all instances
> +      ! grep -R 'GETOPT=getopt' $out
> +      ! grep -R 'GETOPT=/usr/local/bin/getopt' $out

1. please use `-F` too, not only does it make sure no funny regex stuff happens (in case the string changes in the future), but it also improves speed quite a bit (at least last time I checked)
1. do we really need `-R`? Unless I'm mistaken `-r` should suffice since the replaced files are part of the output, not just symlinks. That'd help avoiding to grep any potential linked-in dependencies (again saving some time)

That's mostly nit-picking tho.

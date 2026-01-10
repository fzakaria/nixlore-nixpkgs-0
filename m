From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: Make getopt available in PATH in wrapper
Date: Sat, 10 Jan 2026 17:21:11 +0000
Message-ID: <477217.rc2678832551@nixpkgs.nixlore.dev>
In-Reply-To: <477217.rc2664727179@nixpkgs.nixlore.dev>
References: <477217@nixpkgs.nixlore.dev> <477217.rc2664727179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477217#discussion_r2678832551
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
>        age
>        coreutils
>        findutils
> +      getopt

I had some time to read about this today and see the issue with `pkgs.getopt` now. It's been more than ten years since the last release and even upstream [1] says to use `util-linux` if you are on Linux.

This PR now uses `unixtools.getopt` which gives you `pkgs.util-linux` if you are on Linux and `pkgs.getopt` if you are on MacOS.

https://github.com/NixOS/nixpkgs/blob/0be6e9c6917f59e6325971469a9db7e1f52c5d5b/pkgs/top-level/unixtools.nix#L118-L121


[1] https://frodo.looijaard.name/project/getopt

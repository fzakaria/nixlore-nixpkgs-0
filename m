From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Fri, 26 Jun 2026 08:43:22 +0000
Message-ID: <534656.rc3480209555@nixpkgs.nixlore.dev>
In-Reply-To: <534656.rc3473709212@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.rc3473709212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3480209555
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -221,60 +228,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +        # Use $bindir/busybox directly and 'which sh' instead of 'which ls' since /bin/sh exists in the sandbox but /bin/ls does not
> +        sed -i 's|$(command -v busybox)|$bindir/busybox|' which/which-uses-default-path
> +        sed -i "s/which ls/which sh/" which/which-uses-default-path
> +
> +        # Using yes seems to be ignoring the SIGPIPE signal, which causes the test to hang
> +        # Use seq + sed hack to generate the same output instead
> +        sed -i 's@text=`yes "$text" | head -c 9999`@text=`seq 9999 | sed -E "s/.+/$text/" | head -c 9999`@' md5sum.tests

It doesn't work because the sandbox has a `SIGPIPE` behavior that `yes` is not handling well.
But this got me thinking that maybe this could be something specific to busybox's implementation, so I tried to use coreutils' one and that one works. Replacing the usage of `yes` with the coreutils one seems like a less invasive and more maintainable choice.

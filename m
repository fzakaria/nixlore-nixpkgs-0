From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: fix tests
Date: Thu, 25 Jun 2026 10:33:51 +0000
Message-ID: <534656.rc3473697720@nixpkgs.nixlore.dev>
In-Reply-To: <534656.patch.cc8706d30155@nixpkgs.nixlore.dev>
References: <534656@nixpkgs.nixlore.dev> <534656.patch.cc8706d30155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534656#discussion_r3473697720
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -221,60 +228,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +        # Using yes seems to be ignoring the SIGPIPE signal, which causes the test to hang
> +        # Use seq + sed hack to generate the same output instead
> +        sed -i 's@text=`yes "$text" | head -c 9999`@text=`seq 9999 | sed -E "s/.+/$text/" | head -c 9999`@' md5sum.tests
> +
> +        # start-stop-daemon tests don't work with a symlinked /bin/false
> +        # Use a custom script that exits with 1 instead
> +        sed -i 's|/bin/false|${lib.getExe' falseAlt "false-alt"}|' start-stop-daemon.tests

Could use coreutils-prefixed's gfalse rather than having to make this script.

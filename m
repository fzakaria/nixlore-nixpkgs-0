From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nbd: 3.25 -> 3.27.1
Date: Sat, 02 May 2026 12:38:00 +0000
Message-ID: <515240.rc3176626092@nixpkgs.nixlore.dev>
In-Reply-To: <515240.rc3176604077@nixpkgs.nixlore.dev>
References: <515240@nixpkgs.nixlore.dev> <515240.rc3176604077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515240#discussion_r3176626092
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbd/package.nix b/pkgs/by-name/nb/nbd/package.nix
> @@ -15,26 +21,45 @@
> [...]
>      (fetchpatch {
> -      url = "https://github.com/NetworkBlockDevice/nbd/commit/915444bc0b8a931d32dfb755542f4bd1d37f1449.patch";
> -      hash = "sha256-6z+c2cXhY92WPDqRO6AJ5BBf1N38yTgOE1foduIr5Dg=";
> +      url = "https://github.com/NetworkBlockDevice/nbd/commit/d120710c956dac111ee2a0c3bfa66d1dde5aa0a8.patch";
> +      hash = "sha256-udZtvU/TeB/YSAiQKEhVGoNEWHTPopDAxB8kdg0fWjs=";
> +    })
> +    # Revert: Fix nbd-client cannot find the index when the device name were given without /dev/ prefix
> +    # this breaks when the device name is given with the /dev/ prefix

This behavior is restored in https://github.com/NetworkBlockDevice/nbd/commit/a80304e10e9709d4100c935bc4cdc9086e86d5ff on master. Maybe we shall just apply that patch instead.

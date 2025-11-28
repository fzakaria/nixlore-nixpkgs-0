From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Fri, 28 Nov 2025 18:47:04 +0000
Message-ID: <465685.rc2572305094@nixpkgs.nixlore.dev>
In-Reply-To: <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
References: <465685@nixpkgs.nixlore.dev> <465685.patch.1df3a50dbbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465685#discussion_r2572305094
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
> @@ -1,30 +1,27 @@
> [...]
> +    repo = "tcp-wrappers";
> +    tag = "debian/${version}";
> +    hash = "sha256-SPJmhtgysChnxlta5l1huRq66YcEmHvx1Xs4k7iznTg=";
>    };
>  
>    prePatch = ''
> -    tar -xaf $debian
>      patches="$(cat debian/patches/series | sed 's,^,debian/patches/,') $patches"

```suggestion
    patches="$(cat ${debian}/patches/series | sed 's,^,debian/patches/,') $patches"
```

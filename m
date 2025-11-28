From: "conatsera" <conatsera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36 and fetch patches from salsa
Date: Fri, 28 Nov 2025 19:16:41 +0000
Message-ID: <465685.rc2572338442@nixpkgs.nixlore.dev>
In-Reply-To: <465685.rc2572306452@nixpkgs.nixlore.dev>
References: <465685@nixpkgs.nixlore.dev> <465685.rc2572306452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465685#discussion_r2572338442
X-GitHub-Login: conatsera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
> @@ -1,30 +1,27 @@
> [...]
> +    hash = "sha256-SPJmhtgysChnxlta5l1huRq66YcEmHvx1Xs4k7iznTg=";
>    };
>  
>    prePatch = ''
> -    tar -xaf $debian
>      patches="$(cat debian/patches/series | sed 's,^,debian/patches/,') $patches"
>  
>      substituteInPlace Makefile --replace STRINGS STRINGDEFS

Honestly I can't tell you why this substitution is being made, but it is making one functional substitution in both files. I'm inclined to leave it be

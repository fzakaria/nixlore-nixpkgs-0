From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpmath: skip failing test on x86_64-darwin
Date: Thu, 21 May 2026 15:57:56 +0000
Message-ID: <522656.rc3282569292@nixpkgs.nixlore.dev>
In-Reply-To: <522656.rc3282538963@nixpkgs.nixlore.dev>
References: <522656@nixpkgs.nixlore.dev> <522656.rc3282538963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522656#discussion_r3282569292
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpmath/default.nix b/pkgs/development/python-modules/mpmath/default.nix
> @@ -46,6 +47,16 @@ buildPythonPackage (finalAttrs: {
>      pexpect
>    ];
>  
> +  # Ugly hack to preserve the hash on non-`x86_64-darwin` platforms
> +  ${if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64 then "disabledTests" else null} =

I won't argue that it's better, but I think that it is the widely agreed upon consensus.
So I'll stick with that.

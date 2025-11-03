From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLSAX: fix building on non-default perl
Date: Mon, 03 Nov 2025 02:54:41 +0000
Message-ID: <455809.rc2485200545@nixpkgs.nixlore.dev>
In-Reply-To: <455809.patch.81cced047261@nixpkgs.nixlore.dev>
References: <455809@nixpkgs.nixlore.dev> <455809.patch.81cced047261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455809#discussion_r2485200545
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -38852,7 +38852,7 @@ with self;
>      ];
>      postPatch = ''
>        substituteInPlace Makefile.PL \
> -        --replace-fail "\$(PERL)" "${lib.getExe buildPackages.perl}"
> +        --replace-fail "\$(PERL)" "${lib.getExe perl.perlOnBuild}"

Why not
```suggestion
        --replace-fail "\$(PERL)" perl
```
?

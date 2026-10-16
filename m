From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 20:32:50 +0000
Message-ID: <574680.rc4299063878@nixpkgs.nixlore.dev>
In-Reply-To: <574680.rc4296401747@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.rc4296401747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4299063878
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -2,62 +2,118 @@
> [...]
> -    sha256 = "sha256-2gwzk23t9WRHrXlASzba9HQRijHjH0nfWsBjMcqgq68=";
> +    hash = "sha256-Q1TRIBvFWrc2+TdlmsRCWkMM916VGbkXIWnQ6QREn/o=";
> +    fetchSubmodules = true;
>    };
>  
> +  # Go modules for rssguard-article-extractor, which is built by CMake
> +  postPatch = ''
> +    cp -r --reflink=auto ${finalAttrs.passthru.goModules} resources/scripts/standalone/article-extractor/vendor

No particular reason; was copying from KTailctl package. Fixed.

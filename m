From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundtracker: 1.0.5 -> 1.0.5.1, fix build, clean up
Date: Wed, 12 Nov 2025 22:54:03 +0000
Message-ID: <460605.rc2520059893@nixpkgs.nixlore.dev>
In-Reply-To: <460605.patch.d0a81ec88869@nixpkgs.nixlore.dev>
References: <460605@nixpkgs.nixlore.dev> <460605.patch.d0a81ec88869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460605#discussion_r2520059893
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundtracker/package.nix b/pkgs/by-name/so/soundtracker/package.nix
> @@ -12,22 +12,30 @@
> [...]
>    };
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +  postPatch = ''
> +    substituteInPlace configure.ac \
> +      --replace-fail 'AM_PATH_XML2(2.6.0, [], AC_MSG_ERROR(Fatal error: Need libxml2 >= 2.6.0))' \
> +          'PKG_CHECK_MODULES([XML], [libxml-2.0 >= 2.6.0])' \
> +      --replace-fail 'XML_CPPFLAGS' 'XML_CFLAGS' \

Oh crap i just realized this trailing `\` shouldn't be here. Uh oh.

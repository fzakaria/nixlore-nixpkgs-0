From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.9.23 -> 1.3.2
Date: Thu, 11 Dec 2025 00:36:56 +0000
Message-ID: <443687.rc2608711519@nixpkgs.nixlore.dev>
In-Reply-To: <443687.patch.50489e7c5d89@nixpkgs.nixlore.dev>
References: <443687@nixpkgs.nixlore.dev> <443687.patch.50489e7c5d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443687#discussion_r2608711519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synthv1/package.nix b/pkgs/by-name/sy/synthv1/package.nix
> @@ -2,35 +2,42 @@
> [...]
>      url = "mirror://sourceforge/synthv1/synthv1-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-0V72T51icT/t9fJf4mwcMYZLjzTPnmiCbU+BdwnCmw4=";
> +    hash = "sha256-tCxgJdl5PMNvnhPZOsNhlS3LqBksmXBojfnSLZUZKMY=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail  '"''${CONFIG_PREFIX}/''${CMAKE_INSTALL_LIBDIR}"' '"''${CMAKE_INSTALL_LIBDIR}"'

Would be nice to upstream this

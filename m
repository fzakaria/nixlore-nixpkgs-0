From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrc: 2.3h -> 2.7
Date: Thu, 26 Mar 2026 18:38:33 +0000
Message-ID: <503027.rc2996952626@nixpkgs.nixlore.dev>
In-Reply-To: <503027.patch.3738e8946bae@nixpkgs.nixlore.dev>
References: <503027@nixpkgs.nixlore.dev> <503027.patch.3738e8946bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503027#discussion_r2996952626
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zrc/package.nix b/pkgs/by-name/zr/zrc/package.nix
> @@ -8,15 +8,20 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-3DGXVQ1HWRsfe4AHjN0Rm4JEIlzr4fhvNvPIKIZbI5Q=";
> +    hash = "sha256-zhSrLzC4dCfx6Y7xc/yZHj+8EQd0senY7TWJ6S3Atf8=";
>    };
>  
> +  postPatch = ''
> +    sed -i '/SYSCONFDIR/d' Makefile
> +    sed -i '/etc\/shells/d' Makefile

`etc/shells` does not appear in Makefile. What is this for?

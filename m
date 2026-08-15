From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Sat, 15 Aug 2026 15:34:19 +0000
Message-ID: <536693.rc3789660569@nixpkgs.nixlore.dev>
In-Reply-To: <536693.patch.c8d6e7790c69@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev> <536693.patch.c8d6e7790c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693#discussion_r3789660569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
> @@ -3,38 +3,47 @@
> [...]
> +      url = "https://github.com/xsco/libdjinterop/commit/d21f713440633e41d37df14c8e5cc16be7595a7a.patch";
> +      hash = "sha256-QPgSU1BYl+RAb3sJn5LkbqovhBgCLYw44+d8pr7Tx3M=";
>      })
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +    --replace-fail "VERSION 0.27.2" "VERSION 0.27.1"

```suggestion
      --replace-fail "VERSION 0.27.2" "VERSION ${finalAttrs.version}"
```

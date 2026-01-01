From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normalize: fix build on gcc15
Date: Thu, 01 Jan 2026 13:39:41 +0000
Message-ID: <475899.rc2656365723@nixpkgs.nixlore.dev>
In-Reply-To: <475899.rc2656363231@nixpkgs.nixlore.dev>
References: <475899@nixpkgs.nixlore.dev> <475899.rc2656363231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475899#discussion_r2656365723
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normalize/package.nix b/pkgs/by-name/no/normalize/package.nix
> @@ -5,15 +5,23 @@
> [...]
>    };
> 
> +  postPatch = ''
> +    sed -e '1i #include <string.h>' -i nid3lib/frame_desc.c
> +    substituteInPlace nid3lib/frame_desc.c \
> +      --replace-fail "int strcmp();" ""
> +    substituteInPlace nid3lib/write.c \
> +      --replace-fail "int ftruncate();" "int ftruncate(int a,int b);"

@Sigmanificient Done.

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable EROFS per-CPU workers and page cache share
Date: Thu, 26 Nov 2026 23:57:53 +0000
Message-ID: <591151.rc4714378485@nixpkgs.nixlore.dev>
In-Reply-To: <591151.rc4703847252@nixpkgs.nixlore.dev>
References: <591151@nixpkgs.nixlore.dev> <591151.rc4703847252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591151#discussion_r4714378485
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -769,6 +769,8 @@ let
>  
>        EROFS_FS_ZIP_DEFLATE = whenAtLeast "6.6" yes;
>        EROFS_FS_ZIP_ZSTD = whenAtLeast "6.10" yes;
> +      EROFS_FS_PCPU_KTHREAD = whenAtLeast "6.3" yes;
> +      EROFS_FS_PAGE_CACHE_SHARE = whenAtLeast "7.0" yes;

Looks to be enabled on debian and fedora.

> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1141656#17
> From the EROFS policy perspective, almost every EROFS new feature will
be marked as EXPERIMENTAL initially (e.g. EROFS LZMA, DEFLATE, ZSTD were
all marked as EXPERIMENTAL): since experimental features are new, they
could have some bugs so users need to know they are using a new feature
(as the other new features, this feature also shows "EXPERIMENTAL EROFS
page cache share support in use. Use at your own risk!" when mounting.)

From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Tue, 11 Nov 2025 22:51:12 +0000
Message-ID: <458868.rc2516071154@nixpkgs.nixlore.dev>
In-Reply-To: <458868.rc2509408036@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev> <458868.rc2509408036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#discussion_r2516071154
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -616,11 +619,11 @@ let
> [...]
>  
> -          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
> +          mkfs.${fsType} -b ${blockSize} -F -L ${label} ${extraFsOptions} $diskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
>          ''
>        else
>          ''
> -          mkfs.${fsType} -b ${blockSize} -F -L ${label} $diskImage
> +          mkfs.${fsType} -b ${blockSize} -F -L ${label} ${extraFsOptions} $diskImage

Addressed in b3841eca220d063d565ee6aa042abbc4ce972f89

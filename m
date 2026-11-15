From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: fix SetMem() calls with gnu-efi >= 3.0.18
Date: Sun, 15 Nov 2026 19:11:30 +0000
Message-ID: <588305.rc4579792010@nixpkgs.nixlore.dev>
In-Reply-To: <588305.rc4579414493@nixpkgs.nixlore.dev>
References: <588305@nixpkgs.nixlore.dev> <588305.rc4579414493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588305#discussion_r4579792010
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
> @@ -68,6 +69,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # calls it with the SysV ABI when built with gnu-efi, so it gets a size of 0
> +    # and clears nothing: e.g. `showtools` appends the default tools instead of
> +    # replacing them. Route these calls through gBS->SetMem(), as upstream
> +    # already does for CopyMem().
> +    # https://bugs.gentoo.org/934474
> +    (fetchpatch2 {
> +      name = "refind-0.14.2-fix-gnu-efi-3.0.18.patch";
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-boot/refind/files/refind-0.14.2-fix-gnu-efi-3.0.18.patch?id=7cea90df5543b29b629b40e12235e3cc864bc698";

Done, the patch is now vendored as `0003-fix-gnu-efi-3.0.18-setmem.patch`

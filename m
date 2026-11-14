From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mac-fdisk: vendor patches & fix build
Date: Sat, 14 Nov 2026 16:28:53 +0000
Message-ID: <588253.rc4574638932@nixpkgs.nixlore.dev>
In-Reply-To: <588253.patch.8141841a0b27@nixpkgs.nixlore.dev>
References: <588253@nixpkgs.nixlore.dev> <588253.patch.8141841a0b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588253#discussion_r4574638932
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mac-fdisk/package.nix b/pkgs/by-name/ma/mac-fdisk/package.nix
> @@ -16,61 +15,29 @@ stdenv.mkDerivation {
> [...]
> -    })
> +    ./mac-fdisk-0.1-more-arches.patch
>      # From p16 (source?), adjusts some types & fixes PPC64 support
> -    (fetchpatch {
> -      url = "https://git.adelielinux.org/adelie/packages/-/raw/1fa4c88ee21866eeb0feae8f6b0bf609a04711cc/user/mac-fdisk/mac-fdisk-0.1_p16-ppc64.patch";
> -      sha256 = "sha256-GK0nfga59nOXotkbKI+2ejA9TtyZUwDIxuXWFGGbeFg=";
> -    })
> +    ./mac-fdisk-0.1_p16-ppc64.patch

To avoid "why does this differ from what's on https://git.adelielinux.org/adelie/packages/-/tree/current/user/mac-fdisk ?":

```suggestion
    # includes changes for glibc 2.44 compat: https://git.adelielinux.org/adelie/packages/-/merge_requests/907
    ./mac-fdisk-0.1_p16-ppc64.patch
```

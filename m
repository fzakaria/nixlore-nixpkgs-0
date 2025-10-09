From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh_{hpn,gssapi}: 10.0p2 -> 10.1p1
Date: Thu, 09 Oct 2025 14:54:30 +0000
Message-ID: <450199.rc2417068685@nixpkgs.nixlore.dev>
In-Reply-To: <450199.rc2416648387@nixpkgs.nixlore.dev>
References: <450199@nixpkgs.nixlore.dev> <450199.rc2416648387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450199#discussion_r2417068685
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -93,21 +82,21 @@ in
> [...]
>      extraPatches = [
>        ./ssh-keysign-8.5.patch
>  
>        (fetchpatch {
>          name = "openssh-gssapi.patch";
> -        url = "https://salsa.debian.org/ssh-team/openssh/raw/debian/1%2510.0p1-1/debian/patches/gssapi.patch";
> -        hash = "sha256-7Q27tvtCY3b9evC3lbqEz4u7v5DcerjWZfhh8azIAQo=";
> +        url = "https://salsa.debian.org/ssh-team/openssh/raw/debian/1%25${version}-2/debian/patches/gssapi.patch";

I do not really care which one gets merged but this PR can probably targets master directly.

If I remember correctly we do not use `${version}` because sometimes Debian lags a bit behind and these patches do not always need to be updated.

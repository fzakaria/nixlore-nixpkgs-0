From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh_{hpn,gssapi}: 10.0p2 -> 10.1p1
Date: Thu, 09 Oct 2025 14:28:58 +0000
Message-ID: <450199.rc2417008757@nixpkgs.nixlore.dev>
In-Reply-To: <450199.rc2416648387@nixpkgs.nixlore.dev>
References: <450199@nixpkgs.nixlore.dev> <450199.rc2416648387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450199#discussion_r2417008757
X-GitHub-Login: numinit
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

Looks like @LeSuisse submitted a mostly identical one:

https://github.com/NixOS/nixpkgs/pull/449784

In any case the hash did not change between Debian build numbers. The only other difference between our PRs is that I deleted the version special casing because it is no longer necessary.

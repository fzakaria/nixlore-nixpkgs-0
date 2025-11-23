From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: modernize, add self as maintainer
Date: Sun, 23 Nov 2025 01:36:28 +0000
Message-ID: <458321.rc2553684664@nixpkgs.nixlore.dev>
In-Reply-To: <458321.patch.3f5e8cb94964@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev> <458321.patch.3f5e8cb94964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321#discussion_r2553684664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmnl/package.nix b/pkgs/by-name/li/libmnl/package.nix
> @@ -4,13 +4,13 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libmnl";
>    version = "1.0.5";
>  
>    src = fetchurl {
> -    url = "https://netfilter.org/projects/libmnl/files/${pname}-${version}.tar.bz2";
> -    sha256 = "09851ns07399rbz0y8slrlmnw3fn1nakr8d37pxjn5gkks8rnjr7";
> +    url = "https://netfilter.org/projects/libmnl/files/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

Using pname like this is an anti pattern, please remove it, too, when moderninizing applications.

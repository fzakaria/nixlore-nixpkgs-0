From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsilence: add missing dependency pkg-resources-backport
Date: Sat, 07 Nov 2026 20:59:47 +0000
Message-ID: <584606.rc4503725366@nixpkgs.nixlore.dev>
In-Reply-To: <584606.patch.4e3e22f36f16@nixpkgs.nixlore.dev>
References: <584606@nixpkgs.nixlore.dev> <584606.patch.4e3e22f36f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584606#discussion_r4503725366
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsilence/package.nix b/pkgs/by-name/un/unsilence/package.nix
> @@ -17,10 +17,11 @@ python3Packages.buildPythonPackage rec {
> [...]
>  
>    build-system = with python3Packages; [
> -    setuptools
> +    setuptools_80
>    ];
>  
>    dependencies = with python3Packages; [
> +    setuptools_80

please do not propagate this dependency, it conflicts with normal setuptools

consider https://search.nixos.org/packages?channel=unstable&query=pkg-resources

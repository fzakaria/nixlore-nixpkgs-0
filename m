From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: Ensure packages are not newer than top-level packages
Date: Tue, 18 Aug 2026 18:49:23 +0000
Message-ID: <553684.rc3806976466@nixpkgs.nixlore.dev>
In-Reply-To: <553684.patch.f5b9abb6b843@nixpkgs.nixlore.dev>
References: <553684@nixpkgs.nixlore.dev> <553684.patch.f5b9abb6b843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553684#discussion_r3806976466
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
> @@ -20,11 +20,11 @@
> [...]
>    pname = "binutils-static";
> -  version = "2.47";
> +  version = "2.46";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/binutils/binutils-${version}.tar.xz";
> -    hash = "sha256-FUqyO2AHDo8nATwil38RKUJdZ9HorNbhMBDmF4EeTP8=";
> +    url = "mirror://gnu/binutils/binutils-with-gold-${version}.tar.xz";

We don't use `gold`(see configure flags) so let's use the tarball without it.

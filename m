From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame2010: 0-unstable-2026-09-02 -> 0-unstable-2026-11-22
Date: Thu, 26 Nov 2026 03:04:39 +0000
Message-ID: <593349.rc4703430754@nixpkgs.nixlore.dev>
In-Reply-To: <593349.patch.5b50600ac733@nixpkgs.nixlore.dev>
References: <593349@nixpkgs.nixlore.dev> <593349.patch.5b50600ac733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593349#discussion_r4703430754
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
> @@ -6,15 +6,22 @@
> [...]
> +    hash = "sha256-HDTTdvKx1nYDQ93UUcnebTfX8VB1xWDKBpcQ4KTt4fA=";
>    };
>  
> +  patches = [
> +    # Fix the build: the libretro-common update renamed path_default_slash()
> +    # to PATH_DEFAULT_SLASH(), but retromain.c still used the old name
> +    # https://github.com/libretro/mame2010-libretro/pull/176
> +    ./mame2010-path-default-slash.patch

Would it be simpler to use `substituteInPlace`?

From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: patch helper scripts
Date: Sun, 03 Aug 2025 14:13:08 +0000
Message-ID: <430633.rc2249994417@nixpkgs.nixlore.dev>
In-Reply-To: <430633.rc2249989245@nixpkgs.nixlore.dev>
References: <430633@nixpkgs.nixlore.dev> <430633.rc2249989245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430633#discussion_r2249994417
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashcat/package.nix b/pkgs/by-name/ha/hashcat/package.nix
> @@ -86,10 +92,31 @@ stdenv.mkDerivation rec {
> [...]
> +          # leveldb # Required for bitwarden2hashcat.py, broken since python 3.12 https://github.com/NixOS/nixpkgs/pull/342756
> +          protobuf
> +          pyasn1
> +          pycryptodome
> +          python-snappy
> +          simplejson
> +        ]
> +      );

Thanks! Some of the scripts lacked a shebang entirely, but I can shorten the patch considerably by removing the `/usr/bin/python` and python->python3 entries in there.

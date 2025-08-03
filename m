From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: patch helper scripts
Date: Sun, 03 Aug 2025 14:39:44 +0000
Message-ID: <430633.rc2250004166@nixpkgs.nixlore.dev>
In-Reply-To: <430633.rc2249989245@nixpkgs.nixlore.dev>
References: <430633@nixpkgs.nixlore.dev> <430633.rc2249989245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430633#discussion_r2250004166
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

No, there are at least no references to the filenames, and they show up in $out/bin.
I shortened the patch, and `head result/bin/*.py | grep -A1 '==>' ` still shows all the scripst starting with a shebang into either `python` or `python3` in the correct nix store path.

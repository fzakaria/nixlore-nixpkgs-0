From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Sun, 24 Aug 2025 02:14:22 +0000
Message-ID: <434721.rc2296440931@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2296440931
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -18,18 +18,55 @@ let
> [...]
> +    ${
> +      if oo ? "version" then
> +        ''
> +          # New method for v7+ versions
> +          mkdir -p "$oo_dir"
> +          cd "$oo_dir"
> +          unzip ${onlyoffice_newfetch oo.version oo.hash}
> +          echo "${oo.version}" > "$oo_dir/.version"

This is after `cd $oo_dir` so looks a bit odd.. but the file is present:
```
$ cat result/lib/node_modules/cryptpad/www/common/onlyoffice/dist/v7/.version 
v7.3.3.60+11
```
so I must be missing something

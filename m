From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmctools: fix build
Date: Sat, 24 Jan 2026 07:30:50 +0000
Message-ID: <482924.rc2723838940@nixpkgs.nixlore.dev>
In-Reply-To: <482924.rc2721190493@nixpkgs.nixlore.dev>
References: <482924@nixpkgs.nixlore.dev> <482924.rc2721190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482924#discussion_r2723838940
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmctools/package.nix b/pkgs/by-name/os/osmctools/package.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ zlib ];
> +  env.CFLAGS = "-std=gnu17"; # declares false and true as enum constants

NIX_CFLAGS_COMPILE is more widely used:
```sh
rg -o env.CFLAGS | wc -l
      20
rg -o env.NIX_CFLAGS_COMPILE | wc -l
     994
```

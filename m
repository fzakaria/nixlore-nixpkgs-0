From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmctools: fix build
Date: Fri, 23 Jan 2026 13:26:38 +0000
Message-ID: <482924.rc2721190493@nixpkgs.nixlore.dev>
In-Reply-To: <482924.patch.4aa2c4286469@nixpkgs.nixlore.dev>
References: <482924@nixpkgs.nixlore.dev> <482924.patch.4aa2c4286469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482924#discussion_r2721190493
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

```suggestion

  # Fix build with gcc15 (-std=gnu23)
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
```

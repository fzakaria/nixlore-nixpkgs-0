From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.034 -> 5.038
Date: Tue, 29 Jul 2025 13:29:14 +0000
Message-ID: <429321.rc2239842694@nixpkgs.nixlore.dev>
In-Reply-To: <429321.patch.616e17f2cad2@nixpkgs.nixlore.dev>
References: <429321@nixpkgs.nixlore.dev> <429321.patch.616e17f2cad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429321#discussion_r2239842694
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
> @@ -29,13 +30,14 @@ stdenv.mkDerivation rec {
> [...]
> +    hash = "sha256-uPGVE7y3zm+5ZydGjd1+/kIjW+a5u6d+YzjUSE4KnCY=";
>    };
>  
>    enableParallelBuilding = true;
>    buildInputs = [
>      perl
>      python3
> +    python3Packages.distro

Why not
```suggestion
    (python3.withPackages (p: [p.distro]))
```
? This way, you have less things to override (just `python3`, without `python3Packages`)

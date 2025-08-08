From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Fri, 08 Aug 2025 08:24:19 +0000
Message-ID: <429106.rc2262286421@nixpkgs.nixlore.dev>
In-Reply-To: <429106.patch.883f0b4a82fb@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev> <429106.patch.883f0b4a82fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106#discussion_r2262286421
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
> @@ -52,7 +76,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  doCheck = true;
> +  checkInputs = [
> +    python3
> +  ];
> +
> +  checkFlags = [
> +    "-j1"

```suggestion
    "-j1" # Tests hang when run in parallel.
```

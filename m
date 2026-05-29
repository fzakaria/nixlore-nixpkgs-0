From: "ARizzo35" <ARizzo35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zenoh packages: 1.4.0 -> 1.9.0
Date: Fri, 29 May 2026 16:50:55 +0000
Message-ID: <525450.c4577688836@nixpkgs.nixlore.dev>
In-Reply-To: <525450@nixpkgs.nixlore.dev>
References: <525450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525450#issuecomment-4577688836
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update for the pythonPackage.
> 
> ```
> diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
> index 8946bcc4b3ea..c74b906ce3a5 100644
> --- a/pkgs/development/python-modules/zenoh/default.nix
> +++ b/pkgs/development/python-modules/zenoh/default.nix
> @@ -9,19 +9,19 @@
>  
>  buildPythonPackage rec {
>    pname = "zenoh";
> -  version = "1.6.2"; # nixpkgs-update: no auto update
> +  version = "1.9.0"; # nixpkgs-update: no auto update
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "eclipse-zenoh";
>      repo = "zenoh-python";
>      rev = version;
> -    hash = "sha256-GGqZGtHSCaPeO6wFFBxPjdjhsIdcgI1RJ4mZbGq4uzc=";
> +    hash = "sha256-rKWbJti5bgwAfc8LpQFsU6KhhcWyWAwOX+SF1UAGRbk=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src pname version;
> -    hash = "sha256-2Hieow0+GzcNQmvqsJd+5bpE9RWUDbaBR9jah+O4GtI=";
> +    hash = "sha256-g7Om2QvlbwVmB0wGcbuafUELh53IJ2uM+miHyzBKQQI=";
>    };
> ```
> 
> Haven't found a solution for the zenohd test.

@markuskowa update here: https://github.com/NixOS/nixpkgs/pull/525644

Also I ran `nix build .#nixosTests.zenohd` locally and it passed on my x86_64-linux machine. Where are you seeing test failures?

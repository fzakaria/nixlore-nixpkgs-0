From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Sat, 09 Aug 2025 11:46:53 +0000
Message-ID: <429106.rc2264679834@nixpkgs.nixlore.dev>
In-Reply-To: <429106.patch.67f14b24ee0e@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev> <429106.patch.67f14b24ee0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106#discussion_r2264679834
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mctc-lib/package.nix b/pkgs/by-name/mc/mctc-lib/package.nix
> @@ -3,33 +3,58 @@
> [...]
> +    meson
> +    ninja
> +  ]
> +  ++ lib.optional (buildType == "cmake") cmake;
>  
> -  buildInputs = [ json-fortran ];
> +  buildInputs = [
> +    toml-f

Is that still needed now? It is propagatedBuildInputs of jonquil.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fixes (WIP)
Date: Fri, 19 Sep 2025 18:04:33 +0000
Message-ID: <444403.rc2363971765@nixpkgs.nixlore.dev>
In-Reply-To: <444403.patch.e24192a98c9c@nixpkgs.nixlore.dev>
References: <444403@nixpkgs.nixlore.dev> <444403.patch.e24192a98c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444403#discussion_r2363971765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -67,20 +67,20 @@
> [...]
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
>      name = "${pname}-${version}-vendor";
> -    hash = "sha256-A4I0xAGmwF9Th+g8bWEmhCRTAp4Q6GYkejHKDqoczY4=";
> +    hash = "sha256-owy+6RttjVDCfsnn7MLuMn9/esHPwb7Z7jXqJ4IHfaE=";
>    };
>  
>    # Can't use fetchFromGitHub as the build expects a zipfile

`fetchurl` is a bad idea because the hash isn't stable. I suggest using `fetchFromGitHub` and running `zip` in e.g. `postInstall`

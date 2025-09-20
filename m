From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fixes (WIP)
Date: Sat, 20 Sep 2025 19:45:15 +0000
Message-ID: <444403.rc2365780382@nixpkgs.nixlore.dev>
In-Reply-To: <444403.rc2363971765@nixpkgs.nixlore.dev>
References: <444403@nixpkgs.nixlore.dev> <444403.rc2363971765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444403#discussion_r2365780382
X-GitHub-Login: sarahec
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

I'm letting the corresponding r-ryantm update go through while I replace `fetchzip`. 

I was able to check out the ui sources from github and zip them, but I'm hitting a permission error when the Rust build script tries to copy the zip file into the build directory.

When I'm up and around again, I can step through the build and figure it out.

re: updating `swagger-ui`, 1) the Rust source defaults to using 5.17, 2) I have been able to push it to 5.22, 3) attempts to bump past that have failed to build. Regardless, I will see what it takes to make an upgrade work and/or file a bug upstream.

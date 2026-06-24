From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable zblas3 test on i686
Date: Wed, 24 Jun 2026 08:41:04 +0000
Message-ID: <534853.rc3465720405@nixpkgs.nixlore.dev>
In-Reply-To: <534853.patch.1c4e2b917fdf@nixpkgs.nixlore.dev>
References: <534853@nixpkgs.nixlore.dev> <534853.patch.1c4e2b917fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534853#discussion_r3465720405
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -273,6 +273,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  # Disables the test zblas3, which is very slow (>1h runtime) when building for i686

With `system == "x86_64-linux"` (without having checked if there was an internal cross compilation for some reason), the test didn't finish by itself at all after 8 hours, and had to be killed manually in order to succeed:

> 30/30 Test #15: zblas3 ...........................   Passed  30167.65 sec
> 
> 100% tests passed, 0 tests failed out of 30
> 
> Total Test time (real) = 30233.14 sec

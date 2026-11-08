From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: run tests in parallel
Date: Sun, 08 Nov 2026 13:34:53 +0000
Message-ID: <579076.rc4506397867@nixpkgs.nixlore.dev>
In-Reply-To: <579076.rc4377288661@nixpkgs.nixlore.dev>
References: <579076@nixpkgs.nixlore.dev> <579076.rc4377288661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579076#discussion_r4506397867
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -267,8 +276,11 @@ let
>        enableParallelBuilding = true;
>  
>        doCheck = true;
> +      checkFlags = [ "VERBOSE_FAILURE_PROGRESS=1" ];
> +      checkTarget = "test"; # avoids setup.sh setting VERBOSE=y
>        preCheck = ''
>          patchShebangs util
> +        export HARNESS_JOBS=$NIX_BUILD_CORES

LGTM, thanks! :green_heart:

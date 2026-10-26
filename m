From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: run tests in parallel
Date: Mon, 26 Oct 2026 13:09:24 +0000
Message-ID: <579076.rc4377550854@nixpkgs.nixlore.dev>
In-Reply-To: <579076.rc4377288661@nixpkgs.nixlore.dev>
References: <579076@nixpkgs.nixlore.dev> <579076.rc4377288661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579076#discussion_r4377550854
X-GitHub-Login: whispersofthedawn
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

it's my understanding that we generally only bother to respect this for the common builders. i don't *mind* doing it; if you feel strongly i'm happy to add it. but searching through references to `$NIX_BUILD_CORES` in nixpkgs, i really only see conditionals on `enableParallelChecking` in setup hooks and similar mechanisms, and it seems that low parallelism is a job for `--cores 1`. thoughts?

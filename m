From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.46.2 -> 0.47.0
Date: Thu, 21 May 2026 17:28:56 +0000
Message-ID: <522587.c4510849965@nixpkgs.nixlore.dev>
In-Reply-To: <522587@nixpkgs.nixlore.dev>
References: <522587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522587#issuecomment-4510849965
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```patch
> diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
> index ef202eed44..e694021963 100644
> --- a/pkgs/by-name/ki/kitty/package.nix
> +++ b/pkgs/by-name/ki/kitty/package.nix
> @@ -45,7 +45,7 @@
>    makeBinaryWrapper,
>    darwin,
>    cairo,
> -  fetchpatch,
> +
>  }:
>  
>  with python3Packages;
> @@ -239,8 +239,9 @@
>      rm tools/themes/collection_test.go
>      # passwd_test tries to exec /usr/bin/dscl
>      rm tools/utils/passwd_test.go
> -  '';
> -
> +  '' + ''
> +      rm tools/utils/machine_id/api_test.go
> +    '';
>    checkPhase = ''
>      runHook preCheck
>      
> ```

Sorry for the delay, I was out of office for most of the day and I am not sure I will be able to get back to it this evening still. Please feel free to discard this PR entirely or push to it if necessary in the meantime

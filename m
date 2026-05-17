From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 5.2.0 -> 5.3.1
Date: Sun, 17 May 2026 17:48:55 +0000
Message-ID: <520598.rc3255195897@nixpkgs.nixlore.dev>
In-Reply-To: <520598.rc3253219965@nixpkgs.nixlore.dev>
References: <520598@nixpkgs.nixlore.dev> <520598.rc3253219965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520598#discussion_r3255195897
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastix/package.nix b/pkgs/by-name/el/elastix/package.nix
> @@ -8,19 +8,24 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ itk ];
>  
>    doCheck = !stdenv.hostPlatform.isDarwin; # usual dynamic linker issues
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest -E "(COMPARE_IM|COMPARE_TP)"

i tried it with ctestFlags and with checkFlags and both did not work. ctestFlags doesn't seem to do anything and checkFlags gets expanded to 
```
check flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -E \(COMPARE_IM\|COMPARE_TP\) test
       > make: *** missing separator.  Stop.
```

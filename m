From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 5.2.0 -> 5.3.1
Date: Sat, 16 May 2026 17:39:14 +0000
Message-ID: <520598.rc3253219965@nixpkgs.nixlore.dev>
In-Reply-To: <520598.patch.2765671b0fd6@nixpkgs.nixlore.dev>
References: <520598@nixpkgs.nixlore.dev> <520598.patch.2765671b0fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520598#discussion_r3253219965
X-GitHub-Login: bcdarwin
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

Please leave a comment explaining why these tests were disabled.

Also, is it possible to set `ctestFlags` instead of overriding `checkPhase` here?

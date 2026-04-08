From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Wed, 08 Apr 2026 18:06:22 +0000
Message-ID: <507836.rc3053251277@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3052830806@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3052830806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3053251277
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
> @@ -77,23 +82,23 @@ bash.runCommand "${pname}-${version}"
>        src/misc/wordexp.c
>  
>      # Configure
> +    export CC="${binutilsTargetPrefix}gcc -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-rpath,${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"

I leave that to you --- I could see that making a separate wrapper that we only use once just isn't worth it.

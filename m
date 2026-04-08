From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Wed, 08 Apr 2026 17:29:50 +0000
Message-ID: <507836.rc3053075706@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3052830806@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3052830806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3053075706
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
> @@ -77,23 +82,23 @@ bash.runCommand "${pname}-${version}"
>        src/misc/wordexp.c
>  
>      # Configure
> +    export CC="${binutilsTargetPrefix}gcc -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-rpath,${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"

The way it's set up in the next PR, `musl-static` is compiled by the unwrapped ~build-host-host~ **build-build-host** gcc, and then the wrapper for that gcc actually depends on `musl-static`. But alternatively, we could have two different wrappers where one depends libc and the other doesn't.

EDIT: Minor correction: s/build-host-host/build-build-host/

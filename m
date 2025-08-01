From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.pthreads: Remove win32-pthreads, exclusively use mingwW64 pthreads
Date: Fri, 01 Aug 2025 19:36:55 +0000
Message-ID: <430165.rc2248738065@nixpkgs.nixlore.dev>
In-Reply-To: <430165.rc2248701891@nixpkgs.nixlore.dev>
References: <430165@nixpkgs.nixlore.dev> <430165.rc2248701891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430165#discussion_r2248738065
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -39,13 +39,17 @@ lib.makeScope newScope (
> [...]
>      mingw_w64_headers = callPackage ./mingw-w64/headers.nix { };
>  
> -    mingw_w64_pthreads = callPackage ./mingw-w64/pthreads.nix { stdenv = crossThreadsStdenv; };
> +    mingw_w64_pthreads =
> +      lib.warn "windows.mingw_w64_pthreads is deprecated, windows.pthreads should be preferred"
> +        callPackage
> +        ./mingw-w64/pthreads.nix
> +        { stdenv = crossThreadsStdenv; };

Yeah that works.

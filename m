From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Mon, 01 Dec 2025 13:50:08 +0000
Message-ID: <466688.rc2577158931@nixpkgs.nixlore.dev>
In-Reply-To: <466688.patch.3cf6067b8662@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev> <466688.patch.3cf6067b8662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#discussion_r2577158931
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
> @@ -3,11 +3,13 @@
> [...]
>    stdenv,
> +  capiSupport ? false,
>    cmake,
>    cudaPackages ? { },
>    cudaSupport ? config.cudaSupport,
>    pythonSupport ? true,
>    python3Packages,
> +  sharedLibrarySupport ? false,

I wonder what might be the drawbacks of changing the default by replacing this with `stdenv.hostPlatform.isStatic` (`pkgs.faiss` would be shared, and `pkgs.pkgsStatic.faiss` static)

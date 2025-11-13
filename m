From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.21.1 -> 2025.22, add test for creating executables
Date: Thu, 13 Nov 2025 11:14:23 +0000
Message-ID: <460184.rc2523050068@nixpkgs.nixlore.dev>
In-Reply-To: <460184.rc2520742306@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev> <460184.rc2520742306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184#discussion_r2523050068
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -30,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    # https://github.com/shader-slang/slang/pull/8909
> +    (fetchpatch2 {
> +      url = "https://github.com/shader-slang/slang/commit/18e32d34d5558bda8ff1b6faef034f40414a05ce.patch?full_index=1";
> +      hash = "sha256-SAxNZn7kz8WqgPYmxHrWPmy5/Vo2plPytG0YHzJnp7M=";
> +    })
> +  ];

Bot PR is at #459000, if you prefer we can just merge that and then merge the changes from this PR sans the slang patch

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling: 1.0 -> 1.2
Date: Wed, 03 Sep 2025 00:23:23 +0000
Message-ID: <439741.rc2317468853@nixpkgs.nixlore.dev>
In-Reply-To: <439741.patch.22c7d6a3d7d4@nixpkgs.nixlore.dev>
References: <439741@nixpkgs.nixlore.dev> <439741.patch.22c7d6a3d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439741#discussion_r2317468853
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
> @@ -34,41 +34,41 @@
> [...]
> -    sparseCheckout = [ "clang" ];
> +    repo = "cling";
> +    rev = "v${version}";
> +    sha256 = "sha256-ay9FXANJmB/+AdnCR4WOKHuPm6P88wLqoOgiKJwJ8JM=";
>    };
>  
> -  llvm = llvmPackages_13.llvm.override { enableSharedLibraries = false; };
> +  llvm = llvmPackages_18.llvm.override { enableSharedLibraries = false; };

FWIW, it didn’t seem like disabling `enableSharedLibraries` was necessary; you could probably save an LLVM build by skipping this. (Actually I’m a bit puzzled by the `-resource-dir` flag in general, since the directory doesn’t contain the usual Clang resource directory stuff, but… maybe I just don’t understand Cling.)

(Not a blocker, as not a new issue.)

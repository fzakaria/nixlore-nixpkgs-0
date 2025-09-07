From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 11:15:19 +0000
Message-ID: <440273.rc2328637336@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328637336
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -25,114 +25,91 @@
> [...]
> -      cmake
> -      python3.pythonOnBuildForHost
> -      perl
> -    ]
> -    ++ lib.optionals (lib.versionAtLeast release_version "15") [
> -      ninja
> -    ]
> -    ++ lib.optionals (lib.versionAtLeast release_version "14") [

This can't be folded into the previous conditional in the LLVM 13 removal, but needs to be its own, unconditional list.

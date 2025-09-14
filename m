From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 14 Sep 2025 23:32:09 +0000
Message-ID: <427944.rc2347645204@nixpkgs.nixlore.dev>
In-Reply-To: <427944.rc2347616482@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.rc2347616482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347645204
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
> @@ -24,69 +21,88 @@ let
> [...]
>        inherit (self.llvm) rocm-merged-llvm clang openmp;
>  
> -      rocm-core = self.callPackage ./rocm-core { };
> -      amdsmi = pyPackages.callPackage ./amdsmi {
> -        inherit (self) rocmUpdateScript;
> +      rocm-core = self.callPackage ./rocm-core {
> +        inherit stdenv;
>        };

so this actually changes the stdenv because this is inheriting the original normal stdenv from pkgs from outside the package set. I need to do some renaming.

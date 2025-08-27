From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_17: init at 1.17.1
Date: Wed, 27 Aug 2025 13:56:36 +0000
Message-ID: <437526.rc2304022147@nixpkgs.nixlore.dev>
In-Reply-To: <437526.patch.55038b891cc1@nixpkgs.nixlore.dev>
References: <437526@nixpkgs.nixlore.dev> <437526.patch.55038b891cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437526#discussion_r2304022147
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -328,5 +328,13 @@ rec {
>      doCheck = false;
>    };
>  
> +  crystal_1_17 = generic {
> +    version = "1.17.1";
> +    sha256 = "sha256-+wHhozPhpIsfQy1Lw+V48zvuWCfXzT4IC9KA1AU/DLw=";
> +    binary = binaryCrystal_1_10;
> +    llvmPackages = llvmPackages_18;

FWIW, this supports up to LLVM 21 (though we haven’t bumped our LLVM 21 package to the stable release just yet): https://github.com/crystal-lang/crystal/blob/1.17.1/src/llvm/ext/llvm-versions.txt

(I have commits pending to bump other Crystal LLVM versions as part of dropping old LLVM versions, so just giving a heads up.)

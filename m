From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Sat, 10 Oct 2026 06:42:43 +0000
Message-ID: <571984.rc4236743986@nixpkgs.nixlore.dev>
In-Reply-To: <571984.rc4234553376@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.rc4234553376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4236743986
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
> @@ -2,107 +2,224 @@
> [...]
> +  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
> +  binaryVersion = toString chicken.binaryVersion;
> +
> +  # The chicken that runs where the egg does, which the egg links to and its
> +  # programs run with. Spliced, chicken alone is the one compiling for the
> +  # target platform, which is a cross chicken in the build platform's egg set
> +  # of a cross-compiled one, as that set's target is the host platform.
> +  hostChicken = chicken.__spliced.hostHost or chicken;

If my understanding is correct, `__spliced` ensures we access the correct chicken when linking, the one for the host we intend to run a program on. When doing native builds, `__spliced` doesn't exist, and at that point `chicken` is sufficient since it is the same one that ends up in `nativeBuildInputs`.

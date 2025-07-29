From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 29 Jul 2025 07:11:48 +0000
Message-ID: <428306.rc2238766966@nixpkgs.nixlore.dev>
In-Reply-To: <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.patch.0075e5fa7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2238766966
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    cp -r ${monorepoSrc}/third-party "$out"
> +    chmod -R +w $out/llvm
> +  '';
> +
> +  patches =
> +    lib.optionals (lib.versionAtLeast release_version "16" && lib.versionOlder release_version "19") [
> +      ./dummy_target_16-18.patch
> +    ]

These conditionals (and the 16-18 patch) are no longer necessary.

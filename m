From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Wed, 06 Aug 2025 21:54:05 +0000
Message-ID: <431477.rc2258399158@nixpkgs.nixlore.dev>
In-Reply-To: <431477.rc2257541307@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev> <431477.rc2257541307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#discussion_r2258399158
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -141,7 +141,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
>        hash = "sha256-JykABCaNNhYhZQxCvKiBn54DZ5ZguksgCHnpdwWF2no=";
>        relative = "compiler-rt";
> -    });
> +    })
> +    ++ lib.optional (!haveLibc && isAndroid) [
> +      # conditional for now to not cause mass rebuilds
> +      ./no-libc-android.patch

https://github.com/llvm/llvm-project/pull/152394

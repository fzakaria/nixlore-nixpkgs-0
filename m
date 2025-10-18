From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl.pkgs.Test2Harness: doCheck = false when building native musl/llvm
Date: Sat, 18 Oct 2025 13:10:52 +0000
Message-ID: <451665.rc2442417509@nixpkgs.nixlore.dev>
In-Reply-To: <451665.rc2441735240@nixpkgs.nixlore.dev>
References: <451665@nixpkgs.nixlore.dev> <451665.rc2441735240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451665#discussion_r2442417509
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -33309,7 +33309,9 @@ with self;
>  
>      # The t/integration/preload.t test is broken on riscv64
>      # https://github.com/Test-More/Test2-Harness/issues/290
> -    doCheck = !stdenv.hostPlatform.isRiscV;
> +    # checks on native musl/llvm also fail
> +    doCheck =
> +      !stdenv.hostPlatform.isRiscV && (stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isGnu);

It would appear this isn't necessary anymore, it somehow got silently fixed in staging-next :D

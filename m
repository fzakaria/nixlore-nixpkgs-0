From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Mon, 22 Sep 2025 16:59:27 +0000
Message-ID: <442965.rc2369440468@nixpkgs.nixlore.dev>
In-Reply-To: <442965.rc2367420560@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev> <442965.rc2367420560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#discussion_r2369440468
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
> @@ -104,13 +111,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      ${lib.optionalString isCross ''
>        # Independent from host/target, CC should produce code for the building system.
>        # We only set it when cross-compiling.
>        export CC=${buildPackages.stdenv.cc}/bin/cc
> +      # Prefer external linker for cross, teaching go's internal linker to do cross right is hard
> +      # This flag is baked into the compiler and not just for bootstrap
> +      export GO_EXTLINK_ENABLED=1

Should be fixed now, I was able to `nix build .#pkgsCross.ppc64-elfv1.{buildPackages.go,clickhouse-backup}`, as well as the previous testcases.

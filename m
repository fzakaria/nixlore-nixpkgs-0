From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Mon, 22 Sep 2025 10:09:08 +0000
Message-ID: <442965.rc2367420560@nixpkgs.nixlore.dev>
In-Reply-To: <442965.patch.dbb57d8d86f6@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev> <442965.patch.dbb57d8d86f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#discussion_r2367420560
X-GitHub-Login: OPNA2608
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

This bit here prolly breaks `pkgsCross.ppc64-elfv1.buildPackages.go`:

```
Building packages and commands for target, linux/ppc64.
# cmd/preprofile
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/gofmt
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/cgo
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/cover
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/asm
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/link
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/vet
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/go
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
# cmd/compile
/build/go/pkg/tool/linux_amd64/link: external linking not supported for linux/ppc64
go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install cmd/go cmd/gofmt cmd/asm cmd/cgo cmd/compile cmd/cover cmd/link cmd/preprofile cmd/vet: exit status 1
```

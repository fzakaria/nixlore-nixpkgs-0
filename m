From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: riscv bootstrap
Date: Fri, 02 Oct 2026 21:31:14 +0000
Message-ID: <569501.rc4170001831@nixpkgs.nixlore.dev>
In-Reply-To: <569501.patch.5ac7e1835772@nixpkgs.nixlore.dev>
References: <569501@nixpkgs.nixlore.dev> <569501.patch.5ac7e1835772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569501#discussion_r4170001831
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -207,6 +207,13 @@ let
>      # will refer to the "hello" package built for the ARM6-based
>      # Raspberry Pi.
>      pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
> +    pkgsReverseCross = lib.mapAttrs (
> +      n: localSystem:
> +      nixpkgsFun {
> +        inherit localSystem;
> +        crossSystem = stdenv.hostPlatform.system;

Could we pass `stdenv.hostPlatform` here? Using `.system` changes a musl RISC-V target to glibc and drops `gcc.arch`/`gcc.abi`. I checked that passing the full platform preserves both.

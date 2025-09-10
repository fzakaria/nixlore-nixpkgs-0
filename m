From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 17:54:25 +0000
Message-ID: <439314.rc2337507824@nixpkgs.nixlore.dev>
In-Reply-To: <439314.rc2337484843@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.rc2337484843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2337507824
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -19,6 +19,7 @@
>    cargo,
>    staticCompiler ? false,
>    enableShared ? stdenv.targetPlatform.hasSharedLibraries,
> +  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,

I think that applies for pkgsMusl but not pkgsStatic. Testing with checksec on nixos-unstable:

```shell
$ nix run nixpkgs#checksec file (nix build github:nixos/nixpkgs/nixos-unstable#pkgsMusl.hello --print-out-paths -
-no-link)/bin/hello
RELRO           Stack Canary      NX            PIE             RPATH      RUNPATH      Symbols         FORTIFY    Fortified   Fortifiable      Name                            
Full RELRO      Canary Found      NX enabled    PIE Enabled     No RPATH   RUNPATH      213 symbols     No         0           0                /nix/store/zdfx8s4vyv0hghfi5bb3ib2rpa74xpr3-hello-2.12.2/bin/hello
$ nix run nixpkgs#checksec file (nix build github:nixos/nixpkgs/nixos-unstable#pkgsStatic.hello --print-out-paths
 --no-link)/bin/hello
RELRO           Stack Canary      NX            PIE             RPATH      RUNPATH      Symbols         FORTIFY    Fortified   Fortifiable      Name                            
Partial RELRO   Canary Found      NX enabled    PIE Disabled    No RPATH   No RUNPATH   462 symbols     N/A         0           0                /nix/store/lwnanc42zfbpi2airnmg8h03a1v18whj-hello-static-x86_64-unknown-linux-musl-2.12.2/bin/hello
```

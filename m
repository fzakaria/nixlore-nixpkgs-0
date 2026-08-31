From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 31 Aug 2026 16:17:50 +0000
Message-ID: <557475.rc3896282048@nixpkgs.nixlore.dev>
In-Reply-To: <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.patch.6f5ef0998ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r3896282048
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/9.0/releases.nix b/pkgs/development/compilers/dotnet/9.0/releases.nix
> @@ -525,6 +531,10 @@ rec {
>    sdk_9_0_1xx = buildNetSdk {
>      version = "9.0.120";
>      srcs = {
> +      linux-riscv64 = {
> +        url = "https://github.com/liberodark/dotnet_riscv/releases/download/9.0.120/dotnet-sdk-9.0.120-linux-riscv64.tar.gz";
> +        hash = "sha512-qbSFjTAQMOPKCla5J3jTVzqmpWWXoWIUWkTphzgE1chO9sk9+GMhYtenWF2V35U7UrwKOa/qPcc538XAYHyrpg==";
> +      };

This makes `sdk_9_0` available on RISC-V, but `runtime_9_0.srcs` still has no `linux-riscv64` entry. So `sdk_9_0.runtime` points to an unsupported derivation, and `buildDotnetModule` fails during evaluation because it defaults to the SDK's runtime. .NET 8 and 10 use the SDK tarball as the RISC-V runtime source too. Could we add the corresponding entry to  `runtime_9_0.srcs`?

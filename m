From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixf,nixt,nixd: enable separateDebugInfo, specify meta.pkgConfigModules, fix LLVM discovery
Date: Fri, 02 Oct 2026 03:36:02 +0000
Message-ID: <568564.rc4162647567@nixpkgs.nixlore.dev>
In-Reply-To: <568564.patch.9d80e2d731c8@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev> <568564.patch.9d80e2d731c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564#discussion_r4162647567
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -150,7 +147,11 @@ in
>          zlib
>        ];
>  
> -      nativeBuildInputs = common.nativeBuildInputs ++ [ cmake ];
> +      nativeBuildInputs = common.nativeBuildInputs ++ [
> +        # Meson can use either llvm-config (which lives in libllvm.dev) or CMake to find LLVM
> +        # Since finding LLVM via CMake is more fragile, prefer llvm-config
> +        (lib.getDev llvmPackages.libllvm)

This may break cross-compilation because `llvm-config` typically returns *host* LLVM libraries rather than *target* ones. Ref: https://github.com/NixOS/nixpkgs/pull/318935/changes

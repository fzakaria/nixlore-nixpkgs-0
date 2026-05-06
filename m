From: "SystematicError" <SystematicError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.md-toc: add atheris
Date: Wed, 06 May 2026 20:15:45 +0000
Message-ID: <509412.rc3197208980@nixpkgs.nixlore.dev>
In-Reply-To: <509412.patch.bd225225d0d2@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev> <509412.patch.bd225225d0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412#discussion_r3197208980
X-GitHub-Login: SystematicError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atheris/default.nix b/pkgs/development/python-modules/atheris/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ pybind11 ];
> +
> +  postPatch = ''
> +    patchShebangs setup_utils
> +  '';
> +
> +  # Extracted from find_libfuzzer.sh
> +  env.LIBFUZZER_LIB = "${llvmPackages.compiler-rt}/lib/linux/libclang_rt.fuzzer_no_main-${stdenv.hostPlatform.linuxArch}.a";

This seems to be hard coded for x86_64-linux systems.

For example, on my aarch64-darwin system, the correct path is `.../lib/darwin/libclang_rt.fuzzer_no_main_osx.a`. Note that there is no architecture suffix since MacOS uses a multiarchitecture format.

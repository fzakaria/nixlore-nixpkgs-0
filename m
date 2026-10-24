From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-graphics-compiler: 2.40.13 -> 2.41.15, intel-compute-runtime: 26.31.39395.13 -> 26.35.39758.17
Date: Sat, 24 Oct 2026 18:25:04 +0000
Message-ID: <575234.rc4368055918@nixpkgs.nixlore.dev>
In-Reply-To: <575234.patch.920cdc805f2b@nixpkgs.nixlore.dev>
References: <575234@nixpkgs.nixlore.dev> <575234.patch.920cdc805f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575234#discussion_r4368055918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-graphics-compiler/package.nix b/pkgs/by-name/in/intel-graphics-compiler/package.nix
> @@ -102,8 +92,8 @@ stdenv.mkDerivation rec {
>      # "git am" wants to check the git history if the commit is already applied, but we do not have that.
>      # "git apply" works very similar, but without a git history and supports the same options unlike patch.
>      substituteInPlace llvm-project/llvm/projects/opencl-clang/cmake/modules/CMakeFunctions.cmake \
> -      --replace-fail 'COMMAND ''${GIT_EXECUTABLE} am --3way --keep-non-patch --ignore-whitespace -C0 ' \
> -                     'COMMAND ''${GIT_EXECUTABLE} apply --3way --ignore-whitespace -C0 '
> +      --replace-fail 'COMMAND ''${GIT_EXECUTABLE} am --3way --keep-non-patch --ignore-whitespace' \
> +                     'COMMAND ''${GIT_EXECUTABLE} apply --3way --ignore-whitespace -C0'

Does this break otherwise? if not, I think we should keep this

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve clang-tools wrapper
Date: Wed, 28 Jan 2026 12:53:27 +0000
Message-ID: <484705.rc2736502879@nixpkgs.nixlore.dev>
In-Reply-To: <484705.patch.0273d9cedf93@nixpkgs.nixlore.dev>
References: <484705@nixpkgs.nixlore.dev> <484705.patch.0273d9cedf93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484705#discussion_r2736502879
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -32,9 +50,9 @@ if [ "$extendcpath" = true ]; then
>    export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
>                                                   $(<@clang@/nix-support/libc-cflags))
> 
> -  export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
> -                                                                                        $(<@clang@/nix-support/libcxx-cxxflags) \
> -                                                                                        $(<@clang@/nix-support/libc-cflags))
> +  export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcxxpath ${NIX_CFLAGS_COMPILE} \

Should we not call it buildcpluspath for consistency?

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Thu, 02 Oct 2025 07:59:38 +0000
Message-ID: <445749.rc2397590164@nixpkgs.nixlore.dev>
In-Reply-To: <445749.rc2385809970@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.rc2385809970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2397590164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -1,75 +1,51 @@
> [...]
> +  buildInputs = [ libffi ];
>  
> -    dependencies = [ pycparser ];
> +  dependencies = [ pycparser ];
>  
> -    # The tests use -Werror but with python3.6 clang detects some unreachable code.
> -    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
> +  # The tests use -Werror but with python3.6 clang detects some unreachable code.

Yes, with the new default clang 21, it builds fine without any flags.

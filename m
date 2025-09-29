From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Mon, 29 Sep 2025 07:42:24 +0000
Message-ID: <445749.rc2386999994@nixpkgs.nixlore.dev>
In-Reply-To: <445749.rc2385809970@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.rc2385809970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2386999994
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

I don't know how to test for clang. I've tried some commands, but none overrode gcc.

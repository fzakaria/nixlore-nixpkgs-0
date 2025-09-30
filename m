From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cffi: 1.17.1 -> 2.0.0
Date: Tue, 30 Sep 2025 22:18:00 +0000
Message-ID: <445749.rc2392952159@nixpkgs.nixlore.dev>
In-Reply-To: <445749.rc2385809970@nixpkgs.nixlore.dev>
References: <445749@nixpkgs.nixlore.dev> <445749.rc2385809970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445749#discussion_r2392952159
X-GitHub-Login: mdaniels5757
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

You need to override the attrset passed to buildPythonPackage with "[stdenv](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L197)" set to clangStdenv. A command to do this is `nix-build -I nixpkgs=. --expr 'with (import <nixpkgs> { }); python3Packages.cffi.overridePythonAttrs { stdenv = clangStdenv; }'`.

NIX_CFLAGS_COMPILE seems to be unnecessary now.

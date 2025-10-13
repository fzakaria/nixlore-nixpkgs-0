From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{24,63,84}Binary: drop unnecessary libnuma dep
Date: Mon, 13 Oct 2025 15:43:11 +0000
Message-ID: <451699.rc2426706944@nixpkgs.nixlore.dev>
In-Reply-To: <451699.patch.347062bef5fb@nixpkgs.nixlore.dev>
References: <451699@nixpkgs.nixlore.dev> <451699.patch.347062bef5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451699#discussion_r2426706944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
> @@ -100,10 +100,6 @@ let
>              nixPackage = ncurses6;
>              fileToCheckFor = "libtinfo.so.6";
>            }
> -          {
> -            nixPackage = numactl;
> -            fileToCheckFor = null;
> -          }

There is more `numactl` specific code further down in these files, that seems like it can be removed as well, because the condition would never apply anmyore?

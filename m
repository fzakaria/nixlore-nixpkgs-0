From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Thu, 06 Aug 2026 02:10:50 +0000
Message-ID: <548621.rc3725412337@nixpkgs.nixlore.dev>
In-Reply-To: <548621.rc3712506414@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.rc3712506414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3725412337
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -3,26 +3,53 @@
> [...]
> +  # At the moment, 1 is more tests (and a larger closure),
> +  # 2 is even more (including LLVM/clang/rustc in the closure).
> +  _extraTests ? 0,
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  boost' = python3.pkgs.boost.override { enableStatic = true; };

Looks like they go to $out currently...

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Tue, 04 Aug 2026 12:35:03 +0000
Message-ID: <548621.rc3712506414@nixpkgs.nixlore.dev>
In-Reply-To: <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3712506414
X-GitHub-Login: alyssais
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

FWIW not building Boost static libraries predates multiple outputs.  We could probably default enableStatic to true now as long as they went to a dev output.

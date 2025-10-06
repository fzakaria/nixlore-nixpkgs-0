From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] llvmPackages_21: 21.1.0-rc1 -> 21.1.0-rc2
Date: Mon, 06 Oct 2025 11:49:42 +0000
Message-ID: <448660.rc2405903016@nixpkgs.nixlore.dev>
In-Reply-To: <448660.patch.d3f30193f1b7@nixpkgs.nixlore.dev>
References: <448660@nixpkgs.nixlore.dev> <448660.patch.d3f30193f1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448660#discussion_r2405903016
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -18,14 +18,19 @@
> [...]
> +      cp -r ${monorepoSrc}/llvm "$out"
> +      cp -r ${monorepoSrc}/compiler-rt "$out"
> +      cp -r ${monorepoSrc}/${pname} "$out"
> +    ''
> +    + lib.optionalString (lib.versionAtLeast release_version "21") ''
> +      cp -r ${monorepoSrc}/third-party "$out"
> +    ''
> +  );

This hunk isn't in the original commit. Does that mean there's another commit we should have backported but didn't?

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Tue, 02 Sep 2025 18:02:23 +0000
Message-ID: <437137.rc2316799726@nixpkgs.nixlore.dev>
In-Reply-To: <437137.patch.afd965280e1f@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev> <437137.patch.afd965280e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#discussion_r2316799726
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
> @@ -18,14 +18,19 @@
> [...]
> +      cp -r ${monorepoSrc}/runtimes "$out"
> +      cp -r ${monorepoSrc}/llvm "$out"
> +      cp -r ${monorepoSrc}/compiler-rt "$out"
> +      cp -r ${monorepoSrc}/${pname} "$out"
> +    ''
> +    + lib.optionalString (lib.versionAtLeast release_version "21") ''
> +      cp -r ${monorepoSrc}/third-party "$out"
> +    ''

This contains vendored code and we should probably add Nixpkgs dependencies instead. However, we do this in other LLVM packages already, so it’s not a blocker.

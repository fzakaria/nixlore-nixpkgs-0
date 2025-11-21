From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 21 Nov 2025 16:01:30 +0000
Message-ID: <439258.rc2550243653@nixpkgs.nixlore.dev>
In-Reply-To: <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.patch.370df1e30d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2550243653
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -0,0 +1,268 @@
> [...]
> +        --replace-fail opt-18 opt
> +    '';
> +
> +  # On Linux, use patchelf to modify the executables so that they can
> +  # find editline/gmp.
> +  postFixup =
> +    lib.optionalString (stdenv.hostPlatform.isLinux && !(debUsed.isStatic or false))
> +      # Keep rpath as small as possible, running autoPatchelf makes everything segfault (maybe similar to patchelf#244).

Oh…

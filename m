From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 14:39:26 +0000
Message-ID: <439258.rc2359659161@nixpkgs.nixlore.dev>
In-Reply-To: <439258.r3240122509@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.r3240122509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359659161
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +  # This is extremely bogus and should be investigated.
> +  dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
> +
> +  # On Linux, use patchelf to modify the executables so that they can
> +  # find editline/gmp.
> +  postFixup =
> +    lib.optionalString (stdenv.hostPlatform.isLinux && !(binDistUsed.isStatic or false))
> +      # Keep rpath as small as possible for patchelf#244.  All Elfs

Hmm, I wonder if this workaround is needed here, given that https://github.com/nixos/patchelf/issues/244 is closed.

Maybe `autoPatchelfHook` or similar would just work?!

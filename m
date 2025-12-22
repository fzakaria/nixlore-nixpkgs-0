From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghc/common-hadrian: expand flags for structuredAttrs
Date: Mon, 22 Dec 2025 18:20:43 +0000
Message-ID: <472517.rc2640811144@nixpkgs.nixlore.dev>
In-Reply-To: <472517.rc2637416379@nixpkgs.nixlore.dev>
References: <472517@nixpkgs.nixlore.dev> <472517.rc2637416379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472517#discussion_r2640811144
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -757,10 +753,10 @@ stdenv.mkDerivation (
> [...]
>  
>        # hadrianFlagsArray is created in preConfigure
> -      echo "hadrianFlags: $hadrianFlags ''${hadrianFlagsArray[@]}"
> +      echo "hadrianFlags: ''${hadrianFlags[@]} ''${hadrianFlagsArray[@]}"
>  
>        # We need to go via the bindist for installing
> -      hadrian $hadrianFlags "''${hadrianFlagsArray[@]}" binary-dist-dir
> +      hadrian "''${hadrianFlags[@]}" "''${hadrianFlagsArray[@]}" binary-dist-dir

> Also, we'll run into the same discussion for `generic-builder.nix` in `haskell-modules`.

We will, but since the builder is used for many more different packages, it might make sense to just implement it in a more robust way, that supports both cases, similar to the setup hooks I mentioned earlier.

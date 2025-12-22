From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghc/common-hadrian: expand flags for structuredAttrs
Date: Mon, 22 Dec 2025 18:19:38 +0000
Message-ID: <472517.rc2640807521@nixpkgs.nixlore.dev>
In-Reply-To: <472517.rc2637416379@nixpkgs.nixlore.dev>
References: <472517@nixpkgs.nixlore.dev> <472517.rc2637416379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472517#discussion_r2640807521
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

> That would be my preferred solution also, but then I think we should also revisit #470435 for consistency, where setting `__structuredAttrs = true` was not welcomed.

The difference in that PR was, that the code would behave correctly both with *and* without structuredAttrs. The "consistent" pattern here is: Only add `_structuredAttrs = true` when it actually makes a difference. It does here, because we can't *easily* treat both cases. Ofc it's possible, but we'd have to add the same code as in many of the setup-hooks with `concatTo` etc. - but that'd be overkill for here, where we actually *control the derivation*. Thus, `__structuredAttrs = true` is the preferred solution here, from my perspective.

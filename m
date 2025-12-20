From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compilers/ghc/common-hadrian: expand flags for structuredAttrs
Date: Sat, 20 Dec 2025 22:38:08 +0000
Message-ID: <472517.rc2637416379@nixpkgs.nixlore.dev>
In-Reply-To: <472517.patch.2f79de946a5b@nixpkgs.nixlore.dev>
References: <472517@nixpkgs.nixlore.dev> <472517.patch.2f79de946a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472517#discussion_r2637416379
X-GitHub-Login: sternenseemann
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

We need those to be space split.

```suggestion
      hadrian ''${hadrianFlags[@]} "''${hadrianFlagsArray[@]}" binary-dist-dir
```

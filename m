From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 24 Nov 2025 21:36:16 +0000
Message-ID: <445672.rc2557791885@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2462678811@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2462678811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2557791885
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -541,7 +607,16 @@ let
> [...]
> +        runner =
> +          if (isCross && crossSupport.canCheck) then
> +            (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator)
> +          else
> +            "exec";
> +      in
> +      runner + " " + ''"$@"''
> +    }

No opinion, was simply trying to preserve old behavior.
Not sure what the difference is in practice but adopted this change.
A potential follow-up would be adding "node" as pkgsCross.ghcjs emulator which would make this even simpler

From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Fri, 09 Oct 2026 21:08:28 +0000
Message-ID: <571984.rc4234565719@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.93db0da9bf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4234565719
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
> @@ -55,36 +176,123 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # it anew, as the shell that csc runs the compiler through clears it.
> +  ${if isCrossChicken && stdenv.hostPlatform.isDarwin then "postFixup" else null} = ''
> +    for program in $out/bin/*; do
> +      wrapProgram "$program" --prefix DYLD_LIBRARY_PATH : "$lib/lib"
> +    done
> +  '';
> +
> +  __structuredAttrs = true;

Is this because `TARGET_FEATURES` contains spaces?

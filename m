From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Tue, 13 Oct 2026 03:11:39 +0000
Message-ID: <571984.rc4254314545@nixpkgs.nixlore.dev>
In-Reply-To: <571984.rc4234485307@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.rc4234485307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4254314545
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
> @@ -55,36 +176,123 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # process makes the compiler panic. Searching DYLD_LIBRARY_PATH by leaf name
> +  # comes first, so it makes them share the cross chicken's. Each program sets
> +  # it anew, as the shell that csc runs the compiler through clears it.
> +  ${if isCrossChicken && stdenv.hostPlatform.isDarwin then "postFixup" else null} = ''
> +    for program in $out/bin/*; do
> +      wrapProgram "$program" --prefix DYLD_LIBRARY_PATH : "$lib/lib"
> +    done
> +  '';

I ran this [here](https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6137342020)

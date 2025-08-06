From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Wed, 06 Aug 2025 18:14:27 +0000
Message-ID: <430969.rc2257929440@nixpkgs.nixlore.dev>
In-Reply-To: <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2257929440
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -556,28 +553,32 @@ let
> [...]
> +            ${if enableParallelBuilding then "enableParallelBuilding" else null} = enableParallelBuilding;
> +            ${if enableParallelBuilding then "enableParallelChecking" else null} =
> +              attrs.enableParallelChecking or true;
> +            ${if enableParallelBuilding then "enableParallelInstalling" else null} =
> +              attrs.enableParallelInstalling or true;
> +
> +            ${
> +              if (hardeningDisable != [ ] || hardeningEnable != [ ] || stdenv.hostPlatform.isMusl) then

This condition would _definitely_ be more clear if it were extracted to a variable in the let block, ideally near the definition of `hardeningDisable'`, `defaultHardeningFlags`, etc.

Unrelated to this PR, but `hardeningDisable'` has a `unique` which looks performance intensive and would be great to remove if it can be done without incident. I suspect the order of this list doesn't matter.

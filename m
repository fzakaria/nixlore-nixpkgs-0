From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Tue, 28 Apr 2026 11:52:13 +0000
Message-ID: <509697.rc3153859205@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3153625780@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3153625780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3153859205
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -132,10 +137,13 @@ let
> [...]
>              ''
> -            (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
> +            (prev // (builtins.removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
>          );
>  
> -      finalPackage = mkDerivationSimple overrideAttrs args;
> +      removeAttrs =
> +        attrsToRemove: makeDerivationExtensible (attrs: builtins.removeAttrs (rattrs attrs) attrsToRemove);

If we're just passing the derivation attrs, we don't need this (although I might argue for its usefulness in a separate PR). Today, nix strips some attributes from derivations like `outputChecks` before turning them into devshells. This gets used in devShell.nix

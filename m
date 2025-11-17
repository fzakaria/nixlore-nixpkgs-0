From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: make allowedReference/allowedRequisites nullable when __structuredAttrs is true
Date: Mon, 17 Nov 2025 10:02:05 +0000
Message-ID: <462141.rc2533452760@nixpkgs.nixlore.dev>
In-Reply-To: <462141.rc2533395219@nixpkgs.nixlore.dev>
References: <462141@nixpkgs.nixlore.dev> <462141.rc2533395219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462141#discussion_r2533452760
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -723,7 +730,7 @@ let
>                      value =
>                        let
>                          raw = zipAttrsWith (_: builtins.concatLists) [
> -                          (makeOutputChecks attrs)
> +                          attrsOutputChecksFiltered
>                            (makeOutputChecks attrs.outputChecks.${name} or { })
>                          ];

If there is a package with `{ allowedRequisites = [ ... ]; }`, and I want to override it so to be `{ __structuredAttrs = true; }`; it would then be helpful to cancel the top-level `allowedRequisites` with `null`.

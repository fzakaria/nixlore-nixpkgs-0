From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Thu, 07 Aug 2025 15:17:04 +0000
Message-ID: <430969.rc2260648790@nixpkgs.nixlore.dev>
In-Reply-To: <430969.rc2257907812@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.rc2257907812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2260648790
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -202,17 +202,15 @@ let
> [...]
> -      disallowedRequisites = map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
> -    }
> -    // optionalAttrs (attrs ? allowedReferences) {
> -      allowedReferences = mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
> -    }
> -    // optionalAttrs (attrs ? allowedRequisites) {
> -      allowedRequisites = mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
> +    {

I don’t think inlining it would yield much benefit - it’s called from three separate places with different arguments and there is no repetition in them. But doesn’t hurt to try :)

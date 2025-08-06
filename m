From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Wed, 06 Aug 2025 18:02:47 +0000
Message-ID: <430969.rc2257907812@nixpkgs.nixlore.dev>
In-Reply-To: <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.patch.1d4489dc3265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2257907812
X-GitHub-Login: philiptaron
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

Future: This function itself needs to be on the chopping block -- spot its use down below, where it can be inlined into the two uses.

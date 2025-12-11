From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix inputDerivation in case of __structuredAttrs
Date: Thu, 11 Dec 2025 02:13:25 +0000
Message-ID: <469652.rc2608870138@nixpkgs.nixlore.dev>
In-Reply-To: <469652.rc2607931015@nixpkgs.nixlore.dev>
References: <469652@nixpkgs.nixlore.dev> <469652.rc2607931015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469652#discussion_r2608870138
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -860,12 +860,23 @@ let
> [...]
> +      # inputDerivation produces the inputs; not the outputs, so any
> +      # restrictions on what used to be the outputs don't serve a purpose
> +      # anymore.
> +      outputCheckAttrs = [
> +        "allowedReferences"
> +        "allowedRequisites"
> +        "disallowedReferences"
> +        "dsiallowedRequisites"

ah shit. why does `git push --force-with-lease` not complain, when I've commit something via the github interface??

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 13:02:01 +0000
Message-ID: <451499.rc2426290515@nixpkgs.nixlore.dev>
In-Reply-To: <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev> <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#discussion_r2426290515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -766,6 +766,19 @@ let
> [...]
> +        elemType: size:
> +        let
> +          list = addCheck (types.listOf elemType) (l: length l == size);
> +        in
> +        list
> +        // {
> +          description = "list of ${
> +            optionDescriptionPhrase (class: class == "noun" || class == "composite") elemType

A composite element type without parentheses is probably confusing to read, because the "list" description continues after the item type.
You could solve that by parenthesizing composite item descriptions (removing it from this `||`), or maybe structuring like `fixed-length list of ${n} ${...}`.

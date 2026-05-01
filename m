From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 23:10:27 +0000
Message-ID: <498932.rc3175548902@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3175494848@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3175494848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3175548902
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,23 @@ rec {
> [...]
> -        options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);
> +        options = optionsNix;
>          # merge with an empty set if baseOptionsJSON is null to run markdown
>          # processing on the input options
> -        baseJSON = if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
> +        # TODO: allow baseJSON to be passed to the top-level function as an actual nix attrset instead
> +        baseOptions =
> +          if baseOptionsJSON == null then { } else (builtins.fromJSON (builtins.readFile baseOptionsJSON));

Right, I get a very clear error message when I do run it locally with `--option allow-import-from-derivation false`.

New attempt (cherry-picked onto master) tested with:

* `nix-build nixos/release.nix --option allow-import-from-derivation false -A manual.x86_64-linux`
* `nix-build  --option allow-import-from-derivation false -A nixos-install-tools`
* `nix-build  --option allow-import-from-derivation false -A tests.nixosOptionsDoc`

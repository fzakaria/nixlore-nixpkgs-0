From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Mon, 25 May 2026 15:14:21 +0000
Message-ID: <498932.rc3298873935@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3094576518@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3094576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3298873935
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
>            pkgs.brotli
>            pkgs.python3
>          ];
> -        passAsFile = [ "options" ];
>          options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);

I recently discovered that `__structuredAttrs` enables some other relevant advanced attributes:

- [`allowedReferences`](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-allowedReferences) allows us to whitelist which derivations are referenced.
- [`unsafeDiscardReferences`](https://nix.dev/manual/nix/latest/language/advanced-attributes.html#adv-attr-unsafeDiscardReferences) allows us to discard string context from `NIX_ATTRS_JSON_FILE` and `NIX_ATTRS_SH_FILE` (i.e. the serialized structured attrs).
  - references in `nativeBuildInputs` `etc` are not discarded.
  - not sure if it also discards context from the buildscript.

Here, I think we can match the old behaviour by
1. enabling `__structuredAttrs = true`
2. passing in `options` as an attrset
3. enabling `unsafeDiscardReferences.out = true`
4. reading `options` from `NIX_ATTRS_JSON_FILE`

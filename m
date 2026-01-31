From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Sat, 31 Jan 2026 16:43:44 +0000
Message-ID: <481563.rc2749730351@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728793210@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728793210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2749730351
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -162,6 +172,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    let
> +      emacsPlusPatches = "${emacsPlus}/patches/emacs-${lib.versions.major finalAttrs.version}";
> +    in
> +    lib.optionalString withEmacsPlus ''
> +      for f in ${emacsPlusPatches}/*; do
> +        appendToVar patches "$f"
> +      done
> +    '';

I tried to use the `patches` parameter to mkArgs but it seems perhaps non-idiomatic? It takes a function which accepts `fetchpatch` as a single top level argument, making it incompatible with list concatenation or even callPackage. Is the idea to avoid callPackage in sources.nix? I ended up adding it as an entirely separate patched src using applyPatches as you showed, but it feels a bit superfluous to have these separate layers of sources, when in fact at the end of the day emacs-plus is just stock emacs with some patches.

Anyway, changes pushed, building & testing locally and on ofborg now.

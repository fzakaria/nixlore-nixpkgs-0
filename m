From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Thu, 29 Jan 2026 11:16:29 +0000
Message-ID: <481563.rc2741143787@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728793210@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728793210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2741143787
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

one downside to this is you have to replicate it for every version, while the parameter on the derivation builder is major version agnostic.

otoh does this mean hydra would build emacs plus?

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Mon, 26 Jan 2026 18:39:52 +0000
Message-ID: <481563.rc2728793210@nixpkgs.nixlore.dev>
In-Reply-To: <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.patch.cad46f4fa366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2728793210
X-GitHub-Login: jian-lin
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

This way of adding patches is new and interesting.  I can see a few pros and cons.

pros:
- support multiple Emacs versions easily

cons:
- not clear (from nix code) what patches are added
- not clear (from nix code) what Emacs versions are supported

Maybe it's better to create a new Emacs variant `emacs-plus` and use conventional ways to add patches?

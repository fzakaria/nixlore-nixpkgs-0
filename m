From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Sat, 07 Feb 2026 22:26:04 +0000
Message-ID: <481563.rc2778164755@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728793210@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728793210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2778164755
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

https://github.com/linj-fork/nixpkgs/commit/992c4adafce32df538275e9b16d16f3a7cdba09a looks fine to me, although I might be missing what the difference is with the current PR but I'm happy to do either of the two--in the end it's just trying to conform to the existing organization of emacs variants, for which emacs-plus is an awkward fit no matter how you hold it, I think. But happy to do it that way, too, seems fine to me, thanks.

Just re the other suggestion: yeah, that's so many hashes and explicit babysitting of patch urls. I can already predict upgrading would become a chore.

(of course personally I'd rather do a bash time list of upstream patches so updating really is just a matter of updating the FOD hash, but I'm fine to settle for this :) )

From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: withEmacsPlus, patches for darwin
Date: Thu, 05 Feb 2026 06:56:57 +0000
Message-ID: <481563.rc2767420561@nixpkgs.nixlore.dev>
In-Reply-To: <481563.rc2728793210@nixpkgs.nixlore.dev>
References: <481563@nixpkgs.nixlore.dev> <481563.rc2728793210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481563#discussion_r2767420561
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

> I'm personally not keen to sign up to be a maintainer of manually keeping a list of explicit patches like this

I am a bit confused by "like this".

It is clear that you do not like [listing multiple hashes][3].

What is not clear is whether you only accept [adding patches in make-emacs.nix][1] or you are also fine with [listing patches in sources.nix][2].  If the latter, do you accept [this][4]?  The diff is smaller in that way.

[1]: https://github.com/NixOS/nixpkgs/pull/481563/changes/100af27fc267689b18781e8998f5364de3fc22ca
[2]: https://github.com/NixOS/nixpkgs/pull/481563/changes/cad46f4fa36600f0b54c45fcf2670ac0da6fe689
[3]: https://github.com/linj-fork/nixpkgs/commit/2d3a70a8698a79544ad9f5389c052aa1b54d8283
[4]: https://github.com/linj-fork/nixpkgs/commit/992c4adafce32df538275e9b16d16f3a7cdba09a

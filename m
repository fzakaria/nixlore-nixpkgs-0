From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 22 Jul 2026 02:40:14 +0000
Message-ID: <440544.rc3627031257@nixpkgs.nixlore.dev>
In-Reply-To: <440544.patch.350399c39052@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.patch.350399c39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r3627031257
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,741 @@
> [...]
> +    options
> +    : Options attribute set containing:
> +      - `indent`: Indentation string to use (defaults to empty string, which uses 4 spaces per level)
> +
> +    value
> +    : The Nix value to convert to RON format
> +  */
> +  toRON =

If we're going to use this as a generator, I think it would make much more sense to just use a derivation that calls an existing json -> ron command. I don't expect there to be very much usecase in generating a RON string at eval time.

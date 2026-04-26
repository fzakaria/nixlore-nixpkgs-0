From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 20:08:56 +0000
Message-ID: <513729.rc3144087773@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144059858@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144059858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144087773
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -136,10 +133,12 @@ let
> [...]
> -            );
> -        in
> -        makeDerivationExtensible (extends' (lib.toExtension f0) rattrs);
> +              ''
> +              (prev // (removeAttrs thisOverlay [ "__intentionallyOverridingVersion" ]))
> +          )
> +            (lib.toExtension f0)
> +            rattrs

Good catch, will do.

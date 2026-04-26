From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 22:02:11 +0000
Message-ID: <513729.rc3144236652@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144191461@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144191461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144236652
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -488,59 +475,63 @@ let
> [...]
> +          propagatedTargetTargetOutputs
>          ];
>  
>          derivationArg = removeAttrs attrs removedOrReplacedAttrNames // {
>            ${if (attrs ? name || (attrs ? pname && attrs ? version)) then "name" else null} =
> -            let
> -              # Indicate the host platform of the derivation if cross compiling.
> +            let # Indicate the host platform of the derivation if cross compiling.

Fixed!

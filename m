From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Replace "// optionalAttrs" with nullable attr name
Date: Thu, 07 Aug 2025 15:22:55 +0000
Message-ID: <430969.rc2260665162@nixpkgs.nixlore.dev>
In-Reply-To: <430969.rc2257948845@nixpkgs.nixlore.dev>
References: <430969@nixpkgs.nixlore.dev> <430969.rc2257948845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430969#discussion_r2260665162
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -556,28 +553,32 @@ let
> [...]
>              # TODO: remove platform condition
>              # Enabling this check could be a breaking change as it requires to edit nix.conf
>              # NixOS module already sets gccarch, unsure of nix installers and other distributions
> -            optionalAttrs
> -              (
> +            ${
> +              if
>                  stdenv.buildPlatform ? gcc.arch

You can see in https://github.com/NixOS/nixpkgs/blob/b5ced8fa106eda85ee7379e4ba3b3e13edd695c0/lib/systems/platforms.nix that many less popular platforms have gcc arch parameters.

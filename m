From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 19:45:32 +0000
Message-ID: <513729.rc3144058564@nixpkgs.nixlore.dev>
In-Reply-To: <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.patch.9c56dc667093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144058564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -95,31 +95,28 @@ let
>        # NOTE: the above documentation had to be duplicated in `lib/customisation.nix`: `makeOverridable`.
>        overrideAttrs =
>          f0:
> -        let
> -          extends' =

I guess this was done like this in 77493367043ce3139656e6abf7314cdd5f984a41 since it previously used actual `lib.extends`. But since this is a hot spot I’m okay with losing a little clarity here.
